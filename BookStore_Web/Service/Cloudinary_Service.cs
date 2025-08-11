using CloudinaryDotNet;
using CloudinaryDotNet.Actions;
using System.IO;
using System.Web;

public class CloudinaryService
{
    private Cloudinary cloudinary;

    public CloudinaryService()
    {
        Account account = new Account(
            "dmwbgqjak",
            "292618552326784",
            "VWnOVmajFEpgHAZ0H_WbfYrZ__s"
        );

        cloudinary = new Cloudinary(account);
    }

    public string UploadImage(HttpPostedFileBase file)
    {
        if (file != null && file.ContentLength > 0)
        {
            var uploadParams = new ImageUploadParams()
            {
                File = new FileDescription(file.FileName, file.InputStream),
                Folder = "bookstore" // tùy chọn: tên thư mục trên Cloudinary
            };

            var uploadResult = cloudinary.Upload(uploadParams);
            return uploadResult.SecureUrl.ToString(); // Trả về URL ảnh
        }

        return null;
    }
}
