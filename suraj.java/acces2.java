import java.awt.*;
import java .util.*;
class cylinder{
    private int radius;
    private int height;

    public cylinder(int radius,int height)
    {
        this.radius=radius;
        this.height=height;
    }
    public int getRadius()
    {
        return radius;
    }
    public void setRadius(int radius)
    {
        this.radius=radius;
    }
    public int getHeight(){
        return height;
    }
    public void setHeight(int height) {
        this.height=height;
    }
    public double surfaceArea()
    {
        return 2*Math.PI*radius*radius+2*Math.PI*radius*height;
    }
    public double volume()
    {
        return Math.PI*radius*radius*height;
    }

}
class rectangle {
    private int lenght;
    private int breadth;

    public rectangle(int breadth,int lenght) {
        this.breadth = breadth;
        this.lenght=lenght;
    }


    public int getBreadth() {
        return breadth;
    }

    public void setBreadth(int breadth) {
        this.breadth = breadth;
    }

    public int getLenght() {
        return lenght;
    }

    public void setLenght(int lenght) {
        this.lenght = lenght;
    }
}
public class acces2 {
    public static void main(String[] args) {
        cylinder c=new cylinder(9,12);
        c.setHeight(12);
        System.out.println(c.getHeight());
        c.setRadius(9);
        System.out.println(c.getRadius());

        //problem 2
        System.out.println(c.surfaceArea());
        System.out.println(c.volume() );

        // problrmn 3
        rectangle r=new rectangle(12,56);
        System.out.println(r.getBreadth());
        System.out.println(r.getLenght());


    }
}