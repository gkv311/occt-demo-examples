---
layout: example
title: Visualization / Iso Hatching
categories: examples visualization
permalink: /visualization-iso_hatch/
tclSource: /visualization/iso_hatch.tcl
---

Sample shows the hatching patterns supported by `StdPrs_Isolines` presentation builder:

<div class="btn-group" data-toggle="buttons" style="margin-left: 35px">
  <label class="btn btn-primary active">
    <input type="radio" name="options" id="occHatchLines" checked> Lines
  </label>
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occHatchHexagons"> Hexagons
  </label>
  <label class="btn btn-primary">
    <input type="radio" name="options" id="occHatchStones"> Stones
  </label>
</div>

<br>

<script>
document.getElementById ("occHatchLines").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("test_isohatch LINES;"); }
}
document.getElementById ("occHatchHexagons").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("test_isohatch HEXAGONS"); }
}
document.getElementById ("occHatchStones").onchange = function()
{
  if (this.checked) { DRAWEXE.terminalPasteScript ("test_isohatch STONES"); }
}
</script>
