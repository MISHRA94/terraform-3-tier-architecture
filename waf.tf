# ======================================
# AWS WAF Web ACL
# ======================================

resource "aws_wafv2_web_acl" "main_waf" {

  name  = "three-tier-waf"
  scope = "REGIONAL"

  default_action {
    allow {}
  }


  # ======================================
  # Visibility Configuration
  # ======================================

  visibility_config {

    cloudwatch_metrics_enabled = true

    metric_name = "three-tier-waf"

    sampled_requests_enabled = true
  }


  # ======================================
  # AWS Managed Rule - Common Protection
  # ======================================

  rule {

    name = "AWSManagedRulesCommonRuleSet"

    priority = 1


    override_action {

      none {}
    }


    statement {

      managed_rule_group_statement {

        name = "AWSManagedRulesCommonRuleSet"

        vendor_name = "AWS"
      }
    }


    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "CommonRules"

      sampled_requests_enabled = true
    }
  }


  # ======================================
  # SQL Injection Protection
  # ======================================

  rule {

    name = "AWSManagedRulesSQLiRuleSet"

    priority = 2


    override_action {

      none {}
    }


    statement {

      managed_rule_group_statement {

        name = "AWSManagedRulesSQLiRuleSet"

        vendor_name = "AWS"
      }
    }


    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "SQLInjectionRules"

      sampled_requests_enabled = true
    }
  }


  tags = {

    Name = "Three-Tier-WAF"

  }
}



# ======================================
# Attach WAF to ALB
# ======================================

resource "aws_wafv2_web_acl_association" "alb_association" {

  resource_arn = aws_lb.alb.arn

  web_acl_arn = aws_wafv2_web_acl.main_waf.arn
}