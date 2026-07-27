# ======================================
# CloudFront Distribution
# Origin = Application Load Balancer
# ======================================

resource "aws_cloudfront_distribution" "app_cloudfront" {

  enabled = true

  comment = "Three Tier Architecture CloudFront"


  # ======================================
  # Origin - ALB
  # ======================================

  origin {

    domain_name = aws_lb.alb.dns_name

    origin_id = "ALB-Origin"


    custom_origin_config {

      http_port = 80

      https_port = 443

      origin_protocol_policy = "http-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }


  # ======================================
  # Default Cache Behavior
  # ======================================

  default_cache_behavior {

    target_origin_id = "ALB-Origin"


    viewer_protocol_policy = "redirect-to-https"


    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS"
    ]


    cached_methods = [
      "GET",
      "HEAD"
    ]


    forwarded_values {

      query_string = false


      cookies {

        forward = "none"
      }
    }


    min_ttl = 0

    default_ttl = 3600

    max_ttl = 86400
  }


  # ======================================
  # Price Class
  # ======================================

  price_class = "PriceClass_100"


  # ======================================
  # SSL Certificate
  # ======================================

  viewer_certificate {

    cloudfront_default_certificate = true

  }


  restrictions {

    geo_restriction {

      restriction_type = "none"
    }
  }


  tags = {

    Name = "Three-Tier-CloudFront"

  }
}