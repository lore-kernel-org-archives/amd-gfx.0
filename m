Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8DF60A381A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ai-b.eu header.i=@ai-b.eu header.a=rsa-sha256 header.s=a1 header.b=TADsjUdw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D402112B1C;
	Thu, 10 Dec 2026 13:59:55 +0000 (UTC)
X-Greylist: delayed 422 seconds by postgrey-1.36 at gabe;
 Thu, 10 Dec 2026 10:28:35 UTC
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 838861129D6
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 10:28:35 +0000 (UTC)
Received: from [10.0.0.80] ([93.43.221.111]) by Aruba SMTP with ESMTPSA
 id bbHFxFCfS1OaIbbHFxmbto; Thu, 10 Dec 2026 11:21:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ai-b.eu; s=a1;
 t=1796898090; bh=bBLFfm3Gs/MU/NL5B8TriBsI0GNdcUEd3gyGjBwfq7Q=;
 h=Date:MIME-Version:To:From:Subject:Content-Type;
 b=TADsjUdw5XmXik0NgtQ7xsGC1sfOLNYws5iQU/Ae1je9yKn+MYL1TxmyBW15M+HeR
 FWxtdwOw2zd0yZV/d4Tq6Q+8etkWc/bWYzEkhsgZgaRXlXIsx45B0661Br5OgGT+aJ
 ENVZWqkbuJkYUtGA3M1Z6txn/NeTfu8xKZmaXGxcKpUt0oIlttq9dpOQG21rSaDDTB
 KrJkjESQPtNtyY/tBN879jEMpvqYogWIeKdVIq/5jxF/odBTzdbK9aRlImOGKxjLxH
 5XMBJn0pugoVIpqlVrR95S/mA0GOIIDO2g9kcqvS5jqrl3qCR/98DdipY0DZylSHLI
 6mA02trWHeHeg==
Message-ID: <76959eee-d71e-4281-97a0-2b7146e8f9ba@ai-b.eu>
Date: Thu, 10 Dec 2026 11:21:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: it-IT
To: support@ultralytics.com, amd-gfx@lists.freedesktop.org
Cc: "giovanni.mica@hotmail.it" <giovanni.mica@hotmail.it>,
 Claudio Sizzi <claudio@pietrapiana.it>
From: =?UTF-8?Q?Progetto_AI-B=C2=AE?= <info@ai-b.eu>
Subject: =?UTF-8?Q?Technical_Bug_Report_=E2=80=93_AMD_Radeon_AI_PRO_R9700_?=
 =?UTF-8?Q?=E2=80=93_GPU_Resets=2C_AMDGPU_Timeout_Issues_and_Severe_YOLO_Tra?=
 =?UTF-8?Q?ining_Delays_=7C_AI-B=2Eeu?=
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfF1CKR35Qz94yp6lwGVC4SDmhmxHrfEiQMl7Z+eonDrYLkTNpn7YgNTs1ogv1BEJv+DD9lqSCblgelMAju0Vc8/utUyBimzB6zON3A9mnIPHUW9J22Jc
 eBnbes4XQceZVdcdqvdK8VShroU2t9nGdY3OVwtHLPMoQTiZZzrTNeoK15pMMS6yvmqJlwLEaHFBhOLWOYLj7L1rIcv6WYTR0UcbJG4ha3MdP/HvOxEMOCqb
 Npy5RX9AMTa81W1JH1VcR2Wxz+D7Kt+Os24pXpJ2oafxaIks9kndcFPy1cXGxNND
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear AMD, GIGABYTE, Ultralytics and PyTorch Engineering Teams,

My name is Giovanni, and I am one of the developers of AI-B.eu, an 
artificial intelligence project dedicated to wildfire prevention, early 
smoke detection and environmental monitoring.

We recently upgraded our AI training workstation from an NVIDIA GeForce 
RTX 3060 12 GB to a GIGABYTE Radeon AI PRO R9700 32 GB, specifically to 
improve training performance and enable larger neural network workloads.

Unfortunately, despite the considerable hardware capabilities of this 
professional GPU, we have encountered significant stability and 
performance issues during YOLO model training.

Following an extensive technical investigation, we would like to 
formally report our findings and request coordinated support from the 
engineering teams responsible for the GPU, AMDGPU, ROCm, PyTorch and 
Ultralytics.

1. HARDWARE AND SOFTWARE CONFIGURATION

- GPU: GIGABYTE Radeon AI PRO R9700 AI TOP 32G
- GPU architecture: RDNA 4 – gfx1201
- GPU memory: 32 GB GDDR6
- VBIOS: F40
- CPU: AMD Ryzen 5 3600
- Motherboard: ASUS PRIME B550M-K
- BIOS: 4304
- Power supply: 850 W Gold, with native GPU power connection
- Operating system: Ubuntu MATE 26.04.1 LTS
- Linux kernel: 7.0.0-48-generic
- Graphics driver: AMDGPU
- Mesa: 26.2.4
- ROCm: 10.2.0
- PyTorch: 2.15.0+rocm10.2.0
- HIP: 7.17.26434
- Torchvision: 0.29.2
- Torchaudio: 2.11.1
- Python: 3.14.4
- Ultralytics: 8.4.231

2. CRITICAL GPU STABILITY ISSUE

During YOLO26 segmentation training, particularly when increasing the 
batch size, the GPU repeatedly becomes unresponsive.

The desktop session crashes, the display turns black, GPU memory 
contents are lost, and the graphical environment subsequently restarts.

The Linux kernel reports errors including:

- ring gfx_0.0.0 timeout
- GPU reset begin
- MES failed to respond to msg=REMOVE_QUEUE
- Failed to remove KFD queues
- VRAM is lost due to GPU reset
- device wedged, but recovered through reset

In some cases, multiple consecutive GPU resets are required before the 
system recovers.

This behavior is particularly concerning because exceeding the available 
GPU memory should normally produce a controlled out-of-memory exception 
rather than a GPU reset and the loss of the active desktop session.

3. AMDGPU TIMEOUT INVESTIGATION

During our investigation, we discovered that the installed AMDGPU driver 
reports a default GPU lockup timeout of only 2,000 milliseconds.

We performed a series of controlled tests by modifying the AMDGPU kernel 
timeout parameters.

The results were as follows:

Default GFX timeout: 2 seconds

- YOLO26m-seg, batch 7: training successfully started and ran for more 
than 17 minutes.
- YOLO26m-seg, batch 8: GPU instability and resets.
- YOLO26m-seg, batch 14: GPU instability and resets.

Modified timeout configuration:

amdgpu.lockup_timeout=10000,60000,10000,10000

- Batch 8: successfully started.
- Batch 14: successfully started.
- Batch 16: GPU instability remained.

Further modified timeout configuration:

amdgpu.lockup_timeout=30000,60000,10000,10000

- Batch 16: successfully started and progressed into training.

These results indicate a strong relationship between the AMDGPU timeout 
configuration and the observed GPU instability.

However, increasing watchdog timeouts should be considered a workaround 
rather than a definitive correction. We would like to understand whether 
the original failures are caused by excessive kernel execution times, 
GPU scheduling problems, resource contention, premature timeout 
detection or another issue within the AMD software stack.

Long-duration stability validation is still ongoing.

4. SIGNIFICANT TRAINING INITIALIZATION AND EPOCH TRANSITION DELAYS

In addition to the GPU reset problem, we have observed substantial delays:

- After Ultralytics displays “Starting training” and before the first 
training iteration begins.
- Between the completion of one training epoch and the beginning of the 
next.
- During the initial preparation of GPU workloads.

These delays were not observed to the same extent with our previous 
NVIDIA RTX 3060 12 GB GPU.

The delays remain noticeable even when ordinary per-epoch validation is 
disabled using val=False.

We suspect that one or more of the following components may contribute 
to this behavior:

- MIOpen convolution algorithm selection.
- GPU kernel compilation and caching.
- HIP runtime initialization.
- PyTorch GPU memory allocation and synchronization.
- GPU memory cache cleanup and subsequent reallocation.
- Ultralytics training-loop operations.
- AMDGPU scheduling and preemption.

These are currently working hypotheses, not confirmed root causes. We 
would appreciate assistance in identifying the precise operations 
responsible for the delays and recommendations for profiling them.

5. TRAINING PERFORMANCE

Our dataset contains 34,817 training images and 31,860 validation 
images, with 15 object classes.

Using YOLO26m-seg at an image size of 1024 pixels and Automatic Mixed 
Precision enabled, we observed approximately:

- Batch 7: 2.9 iterations per second.
- Batch 8: 2.4 iterations per second, approximately 30 minutes per epoch.
- Batch 14: 1.5 iterations per second, approximately 24.6 GB of reported 
GPU memory usage.
- Batch 16: 1.3 iterations per second, with an estimated epoch duration 
of approximately 26–28 minutes.

Although the larger batch sizes are now usable with modified timeouts, 
the observed initialization and epoch transition delays remain a concern.

We would like to determine whether additional performance optimizations 
are required for the Radeon AI PRO R9700 and its gfx1201 architecture.

6. TROUBLESHOOTING ALREADY PERFORMED

Before submitting this report, we conducted extensive troubleshooting, 
including:

- Replacement of the previous power supply with an 850 W Gold unit.
- Removal of the previous NVIDIA proprietary graphics driver stack.
- Linux kernel update.
- Mesa graphics stack update.
- Verification of available ROCm updates.
- Verification of PyTorch and ROCm Python package versions.
- Python dependency integrity checks.
- GPU temperature and power monitoring.
- PCIe connection verification.
- GPU memory testing.
- FP16 matrix multiplication stress testing.
- Combined GPU computation and memory stress testing with approximately 
25.26 GiB allocated.
- Synthetic neural network training with forward and backward propagation.
- Testing with Automatic Mixed Precision disabled.
- Testing with SGD instead of MuSGD.
- Testing with TORCH_BLAS_PREFER_HIPBLASLT=0.
- Controlled AMDGPU timeout modifications.

The GPU memory tests did not detect errors within the tested memory 
regions, and the synthetic workloads completed successfully. These 
results do not completely exclude hardware defects, but the failures 
appear to depend strongly on the actual YOLO training workload and 
driver timeout configuration.

7. REPRODUCTION COMMAND

The following command represents our current training workload:

yolo segment train data=/home/ginevra/Desktop/dataset/data.yaml 
model=yolo26m-seg.pt imgsz=1024 epochs=350 batch=16 cache=disk 
patience=0 workers=10 amp=True optimizer=auto device=0 val=False 
save_period=50 flipud=0.0 fliplr=0.5 close_mosaic=50 translate=0.05 
cos_lr=True

The workload uses a custom instance segmentation dataset.

8. REQUEST FOR ENGINEERING INVESTIGATION

We kindly request that the relevant engineering teams investigate:

1. AMDGPU lockup timeout behavior on RDNA 4 professional GPUs under 
Linux kernel 7.0.
2. GPU resets involving the graphics ring and MES queue management.
3. Potential compatibility or optimization issues affecting ROCm-based 
YOLO training.
4. Excessive delays before the first training iteration.
5. Excessive delays between consecutive training epochs.
6. MIOpen kernel compilation, algorithm selection and caching behavior.
7. GPU memory allocation and synchronization overhead.
8. Recommended stable software configurations specifically validated for 
the Radeon AI PRO R9700.
9. Potential driver, firmware, ROCm, PyTorch or Ultralytics corrections 
that could eliminate the need for extended watchdog timeouts.

Given the professional positioning of this GPU and its intended use for 
artificial intelligence workloads, we believe these issues deserve a 
coordinated technical investigation.

Our project is dedicated to wildfire prevention and early detection, 
where the reliability, accuracy and continuity of AI development are 
particularly important.

We selected this GPU because of its 32 GB memory capacity and its 
potential for professional AI workloads. We would therefore appreciate 
assistance in achieving stable and efficient operation without relying 
on undocumented or manually tuned workarounds.

We are available to provide diagnostic logs, kernel traces, hardware 
information, GPU coredumps and additional controlled benchmark results.

Thank you for your attention. We look forward to receiving technical 
feedback and recommendations from your engineering teams.

Kind regards,

Giovanni Pio
AI-B.eu Development Team
Artificial Intelligence for Wildfire Prevention and Early Detection

Website: https://ai-b.eu

Italy

-- 
Progetto AI-B®
Artificial Intelligence for Bushfires

