---
title: "What Is a Software Build System?"
description: >-
  This post describes software build systems and why they are important for
  software delivery pipelines.
tags:
- daily
- build systems
---

This post is to help software leaders seeking excellent team performance by
investing in their software delivery pipelines.

Better software delivery pipelines create better-performing teams. This is
because the pipelines directly affect the DORA metrics: change lead time,
deployment frequency, failed deployment recovery time, change fail rate, and
deployment rework rate. In turn, the DORA metrics reliably predict
organizational performance.

In my consulting practice, I help with all aspects of the delivery pipeline.
I deal with this all the time.

The build system is the software that automates the software delivery pipeline.
It builds what is delivered.

If you have a software project, the build system is your Makefiles, your Bash
scripts, your Dockerfiles, your `package.json` file, your developer README
describing software prerequisites, your Git hooks, your GitHub Actions, your
CI/CD pipeline YAML files, your Kubernetes configuration, your AWS credentials,
your Python testing code, your Pulumi cloud configuration code, your AI model
choices, your AI inference provider, and more. It is a *system* of software.

Your software build pipeline, as a whole, may also include actions by
humans --- approving merge requests, verifying Terraform plans, pressing the
"deploy" button, manually copying OCI images, manually changing DNS routes,
and so on.

Though these human actions are part of the delivery pipeline, I exclude these
things from my definition of "software build system". However, here in this
newsletter, I intend to discuss how to transform these real-world actions into
software actions of the build system.

Welcome to my newsletter about software build systems.
