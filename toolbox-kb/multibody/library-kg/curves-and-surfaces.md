---
type: Simulink Block Category
title: Curves and surfaces
description: Simscape Multibody > Curves and Surfaces (8 blocks)
tags: [toolbox-kb, multibody]
status: draft
sources:
  - resource: matlab:sm_lib
source: toolbox_kb
managed_by: satk
library: Multibody
kb_folder: multibody
category: curves-and-surfaces
block_count: 8
generated: { by: satk-toolbox-build/1, at: "2026-12-01T15:33:22Z" }
---

# Curves and surfaces

## Recommended Blocks

| Block | ReferenceBlock | Since | Intent |
|---|---|---|---|
| Disk | sm_lib/Curves and Surfaces/Disk | R2023a+ | Represents a disk in the xy-plane of the attached frame with center at the origin. Port R is a frame port identified with the reference frame at the center of the disk. Port G is a geometry port that represents the disk defined by this block. |
| Geometry Bundle | sm_lib/Curves and Surfaces/Geometry Bundle | R2026b+ | Ports G1, G2, ... are geometry input ports that represent the geometries being bundled together. Port GB is a geometry output port that represents the bundle of geometries. |
| Grid Surface | sm_lib/Curves and Surfaces/Grid Surface | R2023a+ | Represents a grid surface defined by a rectangular grid in the xy-plane and a Z height associated with each grid point. The grid is in MATLAB’s NDGRID format, that is, the X and Y grid vectors correspond to the rows and columns of the Z matrix respectively. Port R is a frame port identified with a reference frame that positions and orients the surface. Port G is a geometry port that represents the surface defined by this block. |
| Infinite Plane | sm_lib/Curves and Surfaces/Infinite Plane | R2023a+ | Represents a planar geometry that passes through the origin of the attached frame with normal in the positive z direction. Port R is a frame port identified with a reference frame that positions and orients the plane. Port G is a geometry port that represents the plane defined by this block. |
| Line Segment | sm_lib/Curves and Surfaces/Line Segment | R2023b+ | Represents a line segment along the x-axis of the attached frame with the midpoint at the origin. Port R is a frame port identified with the reference frame at the midpoint of the line segment. Port G is a geometry port that represents the line segment defined by this block. |
| Point | sm_lib/Curves and Surfaces/Point | R2023a+ | Represents a point geometry at the origin of the attached frame. Port R is a frame port identified with a reference frame that positions the point. Port G is a geometry port that represents the point defined by this block. |
| Point Cloud | sm_lib/Curves and Surfaces/Point Cloud | R2023a+ | Represents a point cloud geometry. Each point of the cloud is at a fixed offset with respect to the reference frame of the block. Port R is a frame port that represents the reference frame of the point cloud. Port G is a geometry port that represents the point cloud defined by this block. |
| Spline | sm_lib/Curves and Surfaces/Spline | R2023a+ | Represents a 2-D or 3-D spline curve passing through the interpolation points specified. The curve, which can be open or closed, is continuous and based on cubic interpolation between adjacent points. The interpolation points must be parameterized in terms of their coordinates, which are resolved in the reference frame. For 2-D splines, point coordinates are assumed to lie in the xy-plane. Specify an N-by-2 matrix to define a 2-D spline and an N-by-3 matrix to define a 3-D spline. Port R is a frame port that represents the reference frame of the spline curve. Port G is a geometry port that represents the spline curve defined by this block. |
