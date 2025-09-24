import processing.core.PApplet;
import java.util.ArrayList;
import java.util.Iterator;

class Tile {

    private int numRows, numColumns;
    private float tileW, tileH, canvasW, canvasH;
    PApplet p;

    public Tile (PApplet p, int r, int c, int canvasW, int canvasH){
        this.p = p;
        this.numRows = r;
        this.numColumns = c;
        this.tileH = canvasH / r;
        this.tileW = canvasW / c;
        this.canvasW = canvasW;
        this.canvasH = canvasH;
    }

    public void setNumRows(int r){
        this.numRows = r;
        this.tileH = canvasH / r;
    }

    public int getNumRows(){
        return this.numRows;
    }

    public void setNumColumns(int c){
        this.numColumns = c;
        this.tileW = canvasW / c;
    }

    public int getNumColumns(){
        return this.numColumns;
    }

    public float getTileWidth(){
        return this.tileW;
    }

    public float getTileHeight(){
        return this.tileH;
    }

    // Draws gridlines based on number of columns and rows
    public void drawGridLines(){
        p.stroke(0);
        p.strokeWeight(1);

        for(int r = 0; r <= this.numRows; r++){
            p.line(0, r * this.tileH, this.numColumns * this.tileW, r * this.tileH);
        }

        for(int c = 0; c <= this.numColumns; c++){
            p.line(c * this.tileW, 0, c * this.tileW, this.numRows * this.tileH);
        }
    }

    // Used to perform action such as rect(), ellipse(), etc.
    interface CellAction {
        void apply(PApplet p, float x, float y, float w, float h, int row, int col);
    }

    interface CellCompute {
        float apply(float x, float y, float w, float h, int row, int col);
    }

    // Iter through each cell and perfom some action
    public void forEachCell(CellAction action) {
        for (int r = 0; r < numRows; r++) {
            for (int c = 0; c < numColumns; c++) {
                float x = c * tileW;
                float y = r * tileH;
                action.apply(p, x, y, tileW, tileH, r, c);
            }
        }
    }

    // Used to compute perlin noise at each tile in the grid, returns 2D array
    // Work needed
    public float[][] computeNoiseGrid(CellCompute compute) {
        float[][] result = new float [numColumns][numRows];
        for (int r = 0; r < numRows; r++){
            for (int c = 0; c < numColumns; c++) {
                float x = c * tileW;
                float y = r * tileH;
                result[c][r] = compute.apply(x, y, tileW, tileH, r, c);
            }
        }
        return result;
    }

}