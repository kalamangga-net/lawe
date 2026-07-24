# Non-Goals

Lawe is designed to solve specific problems in infrastructure management. 
This document outlines what Lawe does **not** aim to be or do, to help set expectations.

## Not a Configuration Management Tool

While Lawe can execute configuration management tasks via plugins or commands, 
it is not primarily designed as a configuration management tool like Ansible, 
Chef, or Puppet. Lawe focuses on real-time operations, job scheduling, and 
plugin extensibility rather than declarative state management.

## Not a Cloud Provider

Lawe is not a cloud platform and does not provide compute, storage, or networking 
resources as a service. It is a control plane for managing existing infrastructure, 
whether on-premises, in the cloud, or at the edge.

## Not a Monitoring System (Primary Focus)

Although Lawe can collect and display metrics and logs, it is not a dedicated 
monitoring solution like Prometheus, Datadog, or Nagios. For advanced monitoring, 
alerting, and visualization, integrate Lawe with specialized tools.

## Not a CI/CD Platform

Lawe does not include built-in continuous integration or continuous deployment 
pipelines. While jobs can be scheduled and triggered, Lawe lacks features like 
pull request testing, build matrices, and deployment stages found in Jenkins, 
GitLab CI, or GitHub Actions.

## Not a Replacement for SSH

Although Lawe provides secure remote command execution, it is not intended to 
replace SSH for all use cases. Direct SSH access may still be preferred for 
certain administrative tasks, file transfers, or interactive sessions requiring 
full terminal control.

## Not an Inventory Database

Lawe maintains a registry of connected agents, but it is not a comprehensive 
CMDB (Configuration Management Database). It does not track detailed hardware 
specifications, software licenses, or complex dependency maps.

## Not a Secrets Management System

While Lawe can handle sensitive data securely (e.g., encrypting credentials in 
transit and at rest), it is not a dedicated secrets manager like HashiCorp Vault 
or AWS Secrets Manager. For centralized secrets management with advanced features 
like dynamic secrets and leasing, use a dedicated system.

## Not Language-Agnostic

The core of Lawe and its agents are written in Go. While plugins can be developed 
in other languages (via WebSocket or HTTP interfaces), the primary development 
experience is optimized for Go. Lawe does not aim to provide equal first-class 
support for all programming languages in its core.

## Not a Real-Time Analytics Engine

Lawe streams logs and events in real-time, but it is not designed for complex 
event processing, stream analytics, or real-time dashboards with aggregations. 
For such use cases, integrate with stream processing platforms like Apache Kafka 
or Apache Flink.

## Summary

By clarifying what Lawe is not, we can better focus on what it is: a lightweight, 
secure, and extensible control plane for real-time infrastructure operations, 
job scheduling, and plugin-driven automation.