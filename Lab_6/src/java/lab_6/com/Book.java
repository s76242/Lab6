/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab_6.com;
import java.io.Serializable;
import java.util.regex.Pattern;

public class Book implements Serializable {
    private String stuno, stuname, stuprogram;

    public Book() {}

    // Regular Expression: Starts with uppercase letters followed by numbers
    public boolean isStunoValid() {
        return Pattern.matches("^[A-Z]+\\d+$", stuno); 
    }

    public String getStuno() { return stuno; }
    public void setStuno(String stuno) { this.stuno = stuno; }

    public String getStuname() { return stuname; }
    public void setStuname(String stuname) { this.stuname = stuname; }

    public String getStuprogram() { return stuprogram; }
    public void setStuprogram(String stuprogram) { this.stuprogram = stuprogram; }
}