package com.louiekury.media.global.config;

import java.net.URI;
import com.louiekury.media.storage.adapter.out.client.S3MediaObjectStorageAdapter;
import com.louiekury.media.upload.application.model.MediaKeyPrefix;
import java.time.Clock;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.S3ClientBuilder;

@Configuration(proxyBeanMethods = false)
public class MediaConfiguration {
    @Bean
    Clock mediaClock() {
        return Clock.systemUTC();
    }

    @Bean
    MediaKeyPrefix mediaKeyPrefix(@Value("${media.s3.prefix:}") String prefix) {
        return new MediaKeyPrefix(prefix);
    }

    @Bean(destroyMethod = "close")
    S3MediaObjectStorageAdapter s3MediaObjectStorage(
        @Value("${media.s3.bucket}") String bucket,
        @Value("${media.s3.region}") String region,
        @Value("${media.s3.endpoint:}") String endpoint
    ) {
        S3ClientBuilder builder = S3Client.builder().region(Region.of(region));
        // Local MinIO: custom endpoint requires path-style addressing.
        if (!endpoint.isBlank()) {
            builder.endpointOverride(URI.create(endpoint)).forcePathStyle(true);
        }
        return new S3MediaObjectStorageAdapter(builder, bucket);
    }
}
