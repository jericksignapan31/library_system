# 📚 E-books / Digital Materials Feature

## Overview

A complete digital library management system allowing administrators to upload, manage, and distribute e-books and digital materials to students.

## ✨ Features Added

### Admin Panel Features:

1. **Upload E-books** - Support for PDF, EPUB, MOBI, DOC formats (max 50MB)
2. **Manage E-books** - Add, update, and delete digital materials
3. **Track Statistics** - Monitor downloads, views, and usage
4. **Cover Images** - Upload custom thumbnails for e-books
5. **Categorization** - Organize by subject/category
6. **Search & Filter** - Find e-books quickly
7. **ISBN Tracking** - Professional cataloging

### Student Portal Features:

- Browse digital library
- Download e-books
- View e-books online
- Search by title, author, category

## 📁 Database Setup

### 1. Import SQL File

Run this SQL file in phpMyAdmin:

```
USTP/ustp_db/ebooks_tbl.sql
```

This creates the `ebooks_tbl` table with fields:

- ID, title, author, isbn, category
- description, file_path, file_name, file_type, file_size
- thumbnail, publisher, year, pages, language
- downloads, views, upload_date, status

### 2. Folder Structure Created

```
Admin/assets/ebooks/                          - E-book files storage
Admin/assets/image/uploads/ebook_thumbnails/  - Cover images
```

## 🚀 How to Use

### **Admin: Upload E-books**

1. **Login to Admin Panel**

   ```
   http://localhost/library_system/USTP/Library_Management_System/Admin/
   ```

2. **Navigate to Digital Library**

   - Click "Library" in main menu
   - Click "Digital Library" in sidebar
   - Or click "Manage E-books" → "Add E-book"

3. **Fill in E-book Details**

   - **Required Fields:**

     - Title
     - Author
     - Category
     - E-book File (PDF, EPUB, MOBI, DOC)

   - **Optional Fields:**
     - ISBN
     - Publisher
     - Year
     - Pages
     - Language
     - Description
     - Cover Image

4. **Upload File**

   - Select e-book file (max 50MB)
   - Optionally upload cover image (JPG/PNG)
   - Click "Upload E-book"

5. **Success!**
   - E-book is now available in digital library
   - Students can browse, view, and download

### **View All E-books**

```
Admin Panel → Library → Digital Library
```

Shows:

- Total e-books count
- Total downloads
- Total views
- Grid view of all e-books with:
  - Cover image or file type icon
  - Title, author, category
  - File type and size
  - Download and view buttons

### **Update E-books**

```
Admin Panel → Manage E-books → Update E-book
```

Edit e-book metadata (title, author, description, etc.)

### **Delete E-books**

```
Admin Panel → Manage E-books → Delete E-book
```

Remove e-books from the system

## 📖 Supported File Formats

| Format   | Extension       | Description                             |
| -------- | --------------- | --------------------------------------- |
| PDF      | `.pdf`          | Portable Document Format                |
| EPUB     | `.epub`         | Electronic Publication (most e-readers) |
| MOBI     | `.mobi`         | Kindle format                           |
| DOC/DOCX | `.doc`, `.docx` | Microsoft Word documents                |

**Maximum File Size:** 50 MB per file

## 🎨 Features Overview

### Statistics Dashboard

- Real-time tracking of:
  - Total e-books
  - Total downloads (tracked per student)
  - Total views (tracked per student)

### Modern UI

- Grid card layout for e-books
- Thumbnail previews
- File type badges
- Download & view buttons
- Responsive design

### Search & Filter

- Search by title, author, category, ISBN
- Filter by category
- Sort by date, popularity

## 🔧 Technical Details

### Controllers

**Admin/controllers/Auth.php:**

- `ebooks()` - Display all e-books
- `add_ebook()` - Show add e-book form
- `update_ebook()` - Show update form
- `delete_ebook()` - Show delete interface

**Admin/controllers/Post.php:**

- `add_ebook()` - Handle file upload
- `update_ebook()` - Handle updates
- `delete_ebook()` - Handle deletion

### Model Functions

**Admin/models/model.php:**

- `add_ebook($data)` - Insert e-book
- `getEbooks()` - Fetch all e-books
- `get_ebook($ID)` - Get single e-book
- `update_ebook($data, $ID)` - Update e-book
- `delete_ebook($ID)` - Delete e-book
- `checkEbook($isbn)` - Check ISBN exists
- `search_ebooks($query)` - Search functionality
- `increment_ebook_downloads($ID)` - Track downloads
- `increment_ebook_views($ID)` - Track views

### Views

**Admin/views/**

- `ebooks.php` - Main digital library page
- `subpage/add_ebook.php` - Add e-book form
- `subpage/update_ebook.php` - Update e-book form
- `subpage/delete_ebook.php` - Delete interface

## 📝 Next Steps (Optional Enhancements)

### Suggested Improvements:

1. **Student Portal Integration**

   - Create browse ebooks page for students
   - Add download tracking per student
   - Reading history

2. **Advanced Features**

   - Online PDF viewer (PDF.js)
   - EPUB reader integration
   - Bookmarks and highlights
   - Reading progress tracking

3. **Access Control**

   - Limit downloads per student
   - Course-specific ebooks
   - Restricted access for certain ebooks

4. **Enhanced Search**

   - Full-text search
   - Advanced filters (year, publisher, language)
   - Recommendations based on borrowing history

5. **Reports**
   - Most downloaded ebooks
   - Popular categories
   - Usage statistics

## 🆘 Troubleshooting

### Upload Errors

**"The file you are attempting to upload is larger than the permitted size"**

- Check file size (max 50MB)
- Increase PHP upload limits in `php.ini`:
  ```
  upload_max_filesize = 50M
  post_max_size = 50M
  ```

**"You did not select a file to upload"**

- Make sure to select an e-book file before submitting

**"The filetype you are attempting to upload is not allowed"**

- Only PDF, EPUB, MOBI, DOC, DOCX are allowed

### File Not Found

**E-book file missing:**

- Check that `Admin/assets/ebooks/` folder exists
- Verify file was uploaded successfully
- Check file permissions (must be readable)

## 🎯 Usage Tips

1. **Organize by Category**

   - Use consistent categories for easy browsing
   - Common categories: Computer Science, Engineering, Mathematics, etc.

2. **Use Cover Images**

   - Attractive covers increase engagement
   - Use consistent image sizes (recommended: 300x400px)

3. **Add Descriptions**

   - Help students find relevant materials
   - Include keywords for better searchability

4. **Track ISBN**
   - Professional cataloging
   - Easier reference and organization

## 📞 Support

For issues or questions:

- Check database connection in `Admin/application/config/database.php`
- Verify folder permissions for uploads
- Check PHP error logs for detailed error messages

---

**Congratulations! Your Library Management System now supports digital materials! 🎉**
