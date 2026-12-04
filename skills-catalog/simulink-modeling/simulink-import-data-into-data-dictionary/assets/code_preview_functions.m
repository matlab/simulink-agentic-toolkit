% Local functions appended to every generated import_to_<dictname>.m script.
% The generated script calls printCodePreview(targetSldd, modelName) as its
% last step to print example Embedded Coder (ERT) C code for sample entries.
% Append everything before the copyright line; never edit these functions.

function printCodePreview(targetSldd, modelName)
% Print example Embedded Coder (ERT) C code for sample Design Data entries:
% the first Parameter or Signal of each storage class, at most 5.
    dictObj = Simulink.data.dictionary.open(targetSldd);
    entries = find(getSection(dictObj, 'Design Data'));
    seen = {};
    fprintf('\nExample C code (Embedded Coder, ERT target) for sample entries:\n');
    for k = 1:numel(entries)
        obj = getValue(entries(k));
        if ~isa(obj, 'Simulink.Parameter') && ~isa(obj, 'Simulink.Signal')
            continue
        end
        sc = obj.CoderInfo.StorageClass;
        if strcmp(sc, 'Custom')
            sc = obj.CoderInfo.CustomStorageClass;
        end
        if any(strcmp(seen, sc))
            continue
        end
        seen{end+1} = sc; %#ok<AGROW>
        fprintf('\n/* %s: %s, storage class %s */\n', entries(k).Name, class(obj), sc);
        fprintf('%s\n', codeLines(entries(k).Name, obj, sc, modelName));
        if numel(seen) == 5
            break
        end
    end
    if isempty(seen)
        fprintf('  (no Parameter or Signal entries; type and constant code is not previewed)\n');
    end
    fprintf('\nCustom storage classes need an ERT-based system target file.\n');
    close(dictObj);
end

function s = codeLines(name, obj, sc, modelName)
% Return the C declaration and definition lines for one entry.
    sym = name;
    if ~isempty(obj.CoderInfo.Alias)
        sym = obj.CoderInfo.Alias;
    end
    cTypes = struct('double', 'double', 'single', 'float', 'boolean', 'boolean_T', ...
        'int8', 'int8_t', 'uint8', 'uint8_t', 'int16', 'int16_t', 'uint16', 'uint16_t', ...
        'int32', 'int32_t', 'uint32', 'uint32_t', 'auto', 'double');
    dt = obj.DataType;
    if isfield(cTypes, dt)
        cType = cTypes.(dt);
    else
        cType = regexprep(dt, '^Enum:\s*', '');
    end
    isSignal = isa(obj, 'Simulink.Signal');
    dims = '';
    init = '';
    if ~isSignal
        v = obj.Value;
        if numel(v) > 1
            dims = sprintf('[%d]', numel(v));
            init = sprintf(' = { %s, ... }', valueText(v(1), cType));
        else
            init = sprintf(' = %s', valueText(v, cType));
        end
    end
    attrs = struct();
    if isprop(obj.CoderInfo, 'CustomAttributes')
        attrs = obj.CoderInfo.CustomAttributes;
    end
    decl = sprintf('%s %s%s', cType, sym, dims);
    switch sc
        case 'Auto'
            if isSignal
                s = sprintf('/* no global: %s becomes a local variable or reused buffer */', sym);
            else
                s = sprintf('/* no variable: the value%s is inlined where %s is used */', init, sym);
            end
        case 'Model default'
            if isSignal
                s = sprintf('%s_DW.%s   /* member of the model DWork struct */', modelName, sym);
            else
                s = sprintf('%s_P.%s   /* member of the model parameter struct */', modelName, sym);
            end
        case {'ExportedGlobal', 'ExportToFile'}
            s = sprintf('%s%s;   /* definition, in %s */\nextern %s;   /* declaration, in %s */', ...
                decl, init, fileAttr(attrs, 'DefinitionFile', [modelName '.c']), ...
                decl, fileAttr(attrs, 'HeaderFile', [modelName '.h']));
        case {'ImportedExtern', 'ImportFromFile'}
            s = sprintf('extern %s;   /* in %s; define it in your own code */', ...
                decl, fileAttr(attrs, 'HeaderFile', [modelName '_private.h']));
        case 'ImportedExternPointer'
            s = sprintf('extern %s *%s%s;   /* in %s_private.h; dereferenced where used */', ...
                cType, sym, dims, modelName);
        case 'Define'
            s = sprintf('#define %s %s   /* in %s */', sym, strtrim(regexprep(init, '^ = ', '')), ...
                fileAttr(attrs, 'HeaderFile', [modelName '.h']));
        case {'Const', 'Volatile', 'ConstVolatile'}
            q = struct('Const', 'const', 'Volatile', 'volatile', 'ConstVolatile', 'const volatile');
            s = sprintf('%s %s%s;', q.(sc), decl, init);
        case 'GetSet'
            getF = strrep(fileAttr(attrs, 'GetFunction', 'get_$N'), '$N', sym);
            setF = strrep(fileAttr(attrs, 'SetFunction', 'set_$N'), '$N', sym);
            s = sprintf('%s()   /* read */\n%s(value)   /* write */', getF, setF);
        case {'Struct', 'BitField'}
            sn = fileAttr(attrs, 'StructName', modelName);
            s = sprintf('typedef struct { %s; } %s_type;\n%s_type %s;   /* used as %s.%s */', ...
                decl, sn, sn, sn, sn, sym);
        otherwise
            s = sprintf('/* storage class %s: see its definition in the Embedded Coder Dictionary */', sc);
    end
end

function t = valueText(v, cType)
% Format one value the way ERT writes a literal of that C type.
    if islogical(v) || strcmp(cType, 'boolean_T')
        t = char(string(logical(v)));
    elseif any(strcmp(cType, {'double', 'float'}))
        t = sprintf('%.15g', v);
        if ~contains(t, {'.', 'e', 'Inf', 'NaN'})
            t = [t '.0'];
        end
        if strcmp(cType, 'float')
            t = [t 'F'];
        end
    else
        t = sprintf('%d', v);
    end
end

function f = fileAttr(attrs, attrName, default)
% Read a custom attribute, falling back to a default when it is unset.
    f = default;
    if isprop(attrs, attrName) && ~isempty(attrs.(attrName))
        f = attrs.(attrName);
    end
end

% Copyright 2026 The MathWorks, Inc.
