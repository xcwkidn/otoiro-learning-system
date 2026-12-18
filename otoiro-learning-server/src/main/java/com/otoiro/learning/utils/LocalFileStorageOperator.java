package com.otoiro.learning.utils;

import com.otoiro.learning.exception.BusinessException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

/**
 * 本地文件存储工具类：替代原阿里云 OSS 实现。
 */
@Component
public class LocalFileStorageOperator {

    private static final Set<String> ALLOWED_EXTENSIONS = Set.of("jpg", "jpeg", "png", "gif", "webp");
    private static final DateTimeFormatter DIR_FORMATTER = DateTimeFormatter.ofPattern("yyyy/MM");

    @Value("${app.upload-dir:./uploads}")
    private String uploadDir;

    @Value("${app.upload-url-prefix:/api/uploads}")
    private String urlPrefix;

    public String upload(byte[] content, String originalFilename) throws IOException {
        if (content == null || content.length == 0) {
            throw new BusinessException("上传文件不能为空");
        }

        String extension = getExtension(originalFilename);
        if (!ALLOWED_EXTENSIONS.contains(extension)) {
            throw new BusinessException("仅支持 jpg、jpeg、png、gif、webp 格式的图片");
        }

        String relativeDir = LocalDate.now().format(DIR_FORMATTER);
        Path targetDir = Paths.get(uploadDir, relativeDir).toAbsolutePath().normalize();
        Files.createDirectories(targetDir);

        String fileName = UUID.randomUUID().toString().replace("-", "") + "." + extension;
        Files.write(targetDir.resolve(fileName), content);

        String normalizedPrefix = urlPrefix.endsWith("/")
                ? urlPrefix.substring(0, urlPrefix.length() - 1)
                : urlPrefix;
        return normalizedPrefix + "/" + relativeDir + "/" + fileName;
    }

    private String getExtension(String originalFilename) {
        if (originalFilename == null) {
            return "";
        }
        int index = originalFilename.lastIndexOf('.');
        if (index < 0 || index == originalFilename.length() - 1) {
            return "";
        }
        return originalFilename.substring(index + 1).toLowerCase(Locale.ROOT);
    }
}
