package com.example.springbootpet.util;

import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.*;
import java.util.UUID;

/**
 * 文件存储工具：保存到 static/upload/ 目录
 */
public class FileUtil {

    private static final String UPLOAD_DIR = System.getProperty("user.dir") + "/src/main/resources/static/upload/";

    /** 保存文件，返回访问URL路径 */
    public static String save(MultipartFile file) throws IOException {
        Files.createDirectories(Path.of(UPLOAD_DIR));
        String ext = getExt(file.getOriginalFilename());
        String name = UUID.randomUUID().toString().substring(0, 8) + ext;
        Path target = Path.of(UPLOAD_DIR, name);
        file.transferTo(target.toFile());
        return "/upload/" + name;
    }

    private static String getExt(String filename) {
        if (filename == null || !filename.contains(".")) return ".jpg";
        return filename.substring(filename.lastIndexOf("."));
    }
}
