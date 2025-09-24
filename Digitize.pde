import processing.core.PApplet;
import com.hamoid.*;
import java.util.Random;

public class Digitize extends PApplet {
    PImage img;                                             // Object used to work with images
    PApplet p;    
    public int canvasWidth = 500;                           // Set canvas w, best if same is img being digitized
    public int canvasHeight =714;                           // Set canvas h, best if same is img being digitized
    public int numCol = 10;                                 // Set num col, start with smaller number
    public int numRow = (int) (numCol * (715f/500f));       // Num rows calculated based on size of img
    int bg  = color(255);                                   // Set background to black, doesn't matter
    float stepSize = 10;                                    // Step size used to increase numCol with each iteration
    int frameCount = 0;                                     // Set frame count to zero
    int MAX_COL = 150;

    // Creates tiles/grid based on inital values
    Tile tile = new Tile(this, numRow, numCol, canvasWidth, canvasHeight);

    public static void main(String[] args) {
        PApplet.main("Digitize");
    }

    void settings() {
        size(canvasWidth, canvasHeight);
    }

    void setup() {
        strokeWeight(0);                                     // No stroke/outline on rectangle
        frameRate(1);                                        // One frame per second
        img = loadImage("Digitize/data/pearl_earring.jpg");  // Load image from our dir
        img.loadPixels();                                    // Load pixels from image to reference xy coord
    }

    void draw() {
        image(img, 0, 0);                                    // Draw image with top left corner at coordinate (0, 0)
        tile.setNumColumns(numCol);                          // Set num columns of grid, increases after each iter
        tile.setNumRows(numRow);                             // Set num rows of grid, increases after each iter

        tile.forEachCell((p, x, y, w, h, row, col) -> {
            float sampleX = x + w/2;                         // Sample color at the center of each tile
            float sampleY = y + h/2;                         // Sample color at the center of each tile
            color c = img.get(int(sampleX), int(sampleY));   // Set c to color at (x,y)
            fill(c);                                         // Fill rect with sampled color
            rect(x+w, y+h, w, h);                            // Draw filled rect
        });
       saveFrame("Digitize/frames/frame-####.png");          // Save each frame to output dir

       numCol += stepSize;                                   // Increase number of cols by step size
       numRow = (int) (numCol * (715f/500f));                // Calc number of rows after increasing cols

       if (numCol == MAX_COL){                               // Stop when MAX_COL reached
           noLoop();
       }
        
    }
}