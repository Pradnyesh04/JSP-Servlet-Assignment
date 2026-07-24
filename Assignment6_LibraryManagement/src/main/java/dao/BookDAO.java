package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.Book;
import util.DBConnection;

public class BookDAO {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // Insert Book
    public int addBook(Book book) {

        int status = 0;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO books(title,author,publisher,price) VALUES(?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, book.getTitle());
            ps.setString(2, book.getAuthor());
            ps.setString(3, book.getPublisher());
            ps.setDouble(4, book.getPrice());

            status = ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // View All Books
    public ArrayList<Book> getAllBooks() {

        ArrayList<Book> list = new ArrayList<Book>();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM books";

            ps = con.prepareStatement(sql);

            rs = ps.executeQuery();

            while (rs.next()) {

                Book b = new Book();

                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("title"));
                b.setAuthor(rs.getString("author"));
                b.setPublisher(rs.getString("publisher"));
                b.setPrice(rs.getDouble("price"));

                list.add(b);

            }

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;

    }

    // Get Book By ID
    public Book getBookById(int id) {

        Book b = new Book();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM books WHERE id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            rs = ps.executeQuery();

            if (rs.next()) {

                b.setId(rs.getInt("id"));
                b.setTitle(rs.getString("title"));
                b.setAuthor(rs.getString("author"));
                b.setPublisher(rs.getString("publisher"));
                b.setPrice(rs.getDouble("price"));

            }

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return b;

    }

    // Update Book
    public int updateBook(Book b) {

        int status = 0;

        try {

            con = DBConnection.getConnection();

            String sql = "UPDATE books SET title=?, author=?, publisher=?, price=? WHERE id=?";

            ps = con.prepareStatement(sql);

            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getPublisher());
            ps.setDouble(4, b.getPrice());
            ps.setInt(5, b.getId());

            status = ps.executeUpdate();

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

    // Delete Book
    public int deleteBook(int id) {

        int status = 0;

        try {

            con = DBConnection.getConnection();

            String sql = "DELETE FROM books WHERE id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            status = ps.executeUpdate();

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;

    }

}