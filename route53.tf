# ======================================
# Route53 Hosted Zone
# ======================================

resource "aws_route53_zone" "main" {

  name = "Healthcare.com"

  tags = {
    Name = "App-Domain"
  }
}


# ======================================
# www.app.com -> ALB
# ======================================

resource "aws_route53_record" "www" {

  zone_id = aws_route53_zone.main.zone_id

  name = "www.app.com"

  type = "A"


  alias {

    name = aws_lb.alb.dns_name

    zone_id = aws_lb.alb.zone_id

    evaluate_target_health = true
  }
}


# ======================================
# media.app.com -> CloudFront
# ======================================

resource "aws_route53_record" "media" {

  zone_id = aws_route53_zone.main.zone_id

  name = "media.app.com"

  type = "A"


  alias {

    name = aws_cloudfront_distribution.app_cloudfront.domain_name

    zone_id = aws_cloudfront_distribution.app_cloudfront.hosted_zone_id

    evaluate_target_health = false
  }
}