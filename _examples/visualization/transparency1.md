---
layout: example
title: Visualization / Transparency 1 [OIT]
categories: examples visualization
permalink: /visualization-transparency1/
tclSource: /visualization/transparency1.tcl
---

Script displays order-independent transparency (OIT) managed by Graphic3d_RenderingParameters::TransparencyMethod parameter or V3d_View::ChangeRenderingParameters() property.

- Unordered method produces correct transparency only in case of non-overlapping translucent presentations;
- Weighted Blended OIT is a fast approximation that solves order-based issues on overlapped translucent presentations but looses transparency details due to averaged weights;
- Moment-Based OIT produces a fast approximation of transparency effect (better quality and a little bit slower than Weighted Blended OIT);
- Depth Peeling strictly orders overlapped translucent presentations (for each fragment) within specified number of layers and produces high-quality transparency
  when number of peels is enough at the cost of considerably lower performance.

**Activate mode**:

<div class="btn-group" data-toggle="buttons" style="margin-left: 35px">
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occNoOitId"> Unordered
  </label>
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occWeightedOitId"> Weighted OIT
  </label>
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occMomentsOitId"> Moment-based OIT
  </label>
  <label class="btn btn-primary active">
    <input type="radio" name="options" id="occDepthPeelOitId" checked> Depth Peeling OIT
  </label>
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occRayTracingId"> Ray-Tracing
  </label>
</div>
<br>

<script>
document.getElementById ("occNoOitId").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("vrenderparams -raytrace 0 -oit off"); }
}
document.getElementById ("occWeightedOitId").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("vrenderparams -raytrace 0 -oit weight 0.0"); }
}
document.getElementById ("occMomentsOitId").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("vrenderparams -raytrace 0 -oit moment"); }
}
document.getElementById ("occDepthPeelOitId").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("vrenderparams -raytrace 0 -oit peeling 4"); }
}
document.getElementById ("occRayTracingId").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("vrenderparams -raytrace 1 -oit off"); }
}
</script>
