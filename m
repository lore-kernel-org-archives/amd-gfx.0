Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0A5606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJmKuRyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DA4610EC7D;
	Sat,  2 Jan 2027 10:51:43 +0000 (UTC)
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58EA510E00F
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 13:05:23 +0000 (UTC)
Received: by mail-pj2-f6.google.com with SMTP id
 98e67ed59e1d1-3bc20fdd96dso1273528a91.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 05:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798635923; x=1799240723; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mo7EXxhHtRGU7hboRGcmo1jlGLTZpiLBdFITbQPok+g=;
 b=TJmKuRyqsmLeETSzyIAd0KinJ370AJ0AlKBdxt/+v25z2KNHMzTXOSgOdkW1cpXf9v
 QprxlKC8Pgxf5EO90bP0ujKl3RtSVXwpJVX8FoZ3BeIYHhiKRi5CeOSB+LaD8t82OLml
 7k7K+D60AC/BAXHzI3dmYvc/nj+MzYu5uVEKkmXJwBuJ4jdmeNtXP0BSrst8pftPCVQW
 1VvjrTEN1wV9zX/ldB4zTrCsljj33Evz6II8cPbDXa2pNa36aiWG5XGvjh6a3vGJrHjP
 NN0qbWW7fc0KI1DkxrcXimQU27O7lBKVZdCyigu6LEpqUuRaSsXVpEj2m8033UH3Jcaw
 hXKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798635923; x=1799240723;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mo7EXxhHtRGU7hboRGcmo1jlGLTZpiLBdFITbQPok+g=;
 b=O+q6tMy1W8XCTR90wJY2RnyXs4e7Qrd5caMjKDSnigeTWnC4Rx394+SYlcfcp87L3a
 AwrZjfic/7cpmFm4trUOC8tzduK9IKI6Ny1YfmOR44I2ZfnvFVYD3ZPsshNSN2nP3BfU
 K0gMCntdFipfJzqLAQcyzPnS1KkOLhVPO8cGSbYcWb+PtBDwZJ0fVfI1LMGXgCq/5jck
 D0qLWl3jDx6+hY2gTGF9mTi6xN0JOyHYaZOS8Nuo5kNubT8ce20nJsuKLeIoPk4sJ7gr
 qWQlsuAP8ckma7L3EYLbjFLLroDUHwEdqNki+vJO4O00CFxEfJ2oP1rer5ib0cccCqL6
 8RDw==
X-Forwarded-Encrypted: i=1;
 AL+hErFE/eG8tgeAmjBHfdTO8pKSgjXhPPZn+67mwaOeY4FIPDv1gUySEbUZyok9oJpIjtV/YP24veaT@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4KRxaEV+/1CbmWyMnHCKkpJ2ygfPKKGJKm00jaFqQdoWvDrre
 X/gHmMFFU5SL2jRsV2X5ljWJGZIDmKrks+SoycEGBD8/erYL1Fo89tZy
X-Gm-Gg: AZFdTZc4Jlb9dN3fl9Vv/RKUfcv88lxbbOw/Gd5RmMCZDaxaqX7AUmOaMpbmdTfCjAZ
 CC31ku3KeXqSwmESrLTEDUs+EcNXDAihPdyoPbs1xDpyMRNFWlesN+avUYAmqKiQs2tj5iB3CVr
 ljxnlVd0oW296fs+siPfm8Rw6djinEYrjhOhkuOyL7QdYA3wrCcZJhQLSYizfTZyiOcpe+A4YX3
 o1DsqmLrPIZ3GpwxaW5pdS7EZggq7Xja1DAZHfE/0pzBGC/E9fNuTewB4TYnWlc5A56do3yAaYu
 oRppU0cBFCewQOMij0Dw9W/tPCU0E4LESCXIoLpyn9nBbxDTDgK+pq+Wh2qF/Oe+iW98wSJBPuP
 yuQHXv3mtgfwwR/DATOBklmwUwcTRsU2X1Ro0qmB2zJu+Qw35tQq3NQIgI4HCjbUP3OsovAKPX0
 0gsp8CUp5hzxsClshAj+Cm64WCPt3GTPl1IBIZ9J52BiWBb7GZO51SNPonq52N6IAreZBAPgOk/
 x0RQKQLNMNI19W/LE5Xq0/ZVbP5roGA06/T3PG3mGqsWH4MVcqzVPqV+hqFjldOGmbTg66k3/ge
 xqpjJqoNRcFZKqWGUHjlThOOZn+Mlck/9SPDvAqqxQQ1w8K3/dWfB0zNGxbH9LCODPEQTy7a/0E
 /2y3W
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id
 98e67ed59e1d1-3bc99b08a99mr6675446a91.25.1798635922687; 
 Wed, 30 Dec 2026 05:05:22 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm60131826a91.0.2026.12.30.05.05.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:05:22 -0800 (PST)
From: l1za0.sec@gmail.com
To: alexander.deucher@amd.com
Cc: christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch,
 timur.kristof@gmail.com, pierre-eric.pelloux-prayer@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org, Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH] drm/amdgpu: subtract the VCE1 firmware signature size
Date: Wed, 30 Dec 2026 21:05:08 +0800
Message-Id: <20261230130508.4137844-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vce_v1_0_load_fw() copies the microcode payload with

	ucode_size = hdr->ucode_size_bytes - sizeof(struct vce_v1_0_fw_signature *);

which subtracts the size of a pointer instead of the size of the
signature object. On 64-bit that makes the copy 324 bytes longer than
the microcode payload, so it reads past the end of the firmware buffer.

Subtract sizeof(*sign), decode the little-endian length, and reject
lengths shorter than the signature before subtracting.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3e5a1d5bb2ff ("drm/amdgpu/vce1: Fix VCE 1 firmware size and offsets")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
(-machine q35, 512 MiB, one vCPU, no disk or network device) with
CONFIG_DRM_AMDGPU=y and CONFIG_DRM_AMDGPU_SI=y.

The guest has no AMD GPU, and the VCE1 path is normally reached during
amdgpu probe on Southern Islands hardware. A restricted test-only harness
therefore fabricates the minimum amdgpu_device/vce state, resolves the
unmodified static vce_v1_0_load_fw() through a temporary kprobe on its
symbol, and calls it directly. It does not exercise a real PCI probe or
a VCE engine; this is a software-harness test of the firmware-size
arithmetic in the target function, not a test on AMD hardware.

The synthetic firmware is a 12288-byte vmalloc buffer placed so that its
end is at a page boundary. It has a 4096-byte header area, a
ucode_size_bytes value of 8192, and a 332-byte signature at offset 4096.
CHIP_TAHITI is selected and the signature table contains one matching
entry.

Before the patch, ucode_size is 8192 - 8 = 8184, while the source
&sign[1] starts at offset 4428. The copy therefore reaches the unmapped
guard page at offset 12288 and causes a native page fault Oops in
memcpy_toio (RIP: memcpy_toio+0x35/0x50) called from
vce_v1_0_load_fw+0x10f/0x150. The fault address equals the end of the
vmalloc buffer, the source pointer RSI equals that address, and RDX is
0x1ff8 (8184). In five fresh boots this happened 5/5 times.

With this patch applied, the same frozen initramfs, firmware buffer and
call path return 0 and set keyselect to the signature value in ten fresh
boots, with no page fault, Oops or panic (0/10). Summary: before 5/5
page faults; after 0/10.

On this x86_64 configuration memcpy_toio() uses string instructions, so
KASAN does not instrument this source read. The observed symptom is the
native guard-page page fault, not a KASAN report. The buffer is aligned
at a page boundary to make the overread observable; a firmware buffer
not placed there can read into adjacent memory without faulting.

 drivers/gpu/drm/amd/amdgpu/vce_v1_0.c | 7 +++++--
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
--- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
@@ -201,7 +201,10 @@
 
 	hdr = (const struct common_firmware_header *)adev->vce.fw->data;
 	ucode_offset = le32_to_cpu(hdr->ucode_array_offset_bytes);
-	ucode_size = hdr->ucode_size_bytes - sizeof(struct vce_v1_0_fw_signature *);
+	ucode_size = le32_to_cpu(hdr->ucode_size_bytes);
+	if (ucode_size < sizeof(*sign))
+		return -EINVAL;
+	ucode_size -= sizeof(*sign);
 	cpu_addr = adev->vce.cpu_addr;
 
 	sign = (void *)adev->vce.fw->data + ucode_offset;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0


===== vce1_fw_probe.c =====

#include <linux/err.h>
#include <linux/firmware.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/kprobes.h>
#include <linux/module.h>
#include <linux/slab.h>
#include <linux/string.h>
#include <linux/vmalloc.h>

#include "amdgpu.h"
#include "amdgpu_vce.h"

#define VCE1_TEST_PAGE_SIZE 4096U
#define VCE1_TEST_FW_LEN (3U * VCE1_TEST_PAGE_SIZE)
#define VCE1_TEST_UCODE_OFFSET VCE1_TEST_PAGE_SIZE
#define VCE1_TEST_UCODE_BYTES (2U * VCE1_TEST_PAGE_SIZE)
#define VCE1_TEST_SIGNATURE_SIZE 332U
#define VCE1_TEST_SIGN_LENGTH 256U
#define VCE1_TEST_BO_SIZE (1024U * 1024U)

struct vce1_test_fw_signature {
	int32_t offset;
	uint32_t length;
	int32_t number;
	struct {
		uint32_t chip_id;
		uint32_t keyselect;
		uint32_t nonce[4];
		uint32_t sigval[4];
	} val[8];
};

_Static_assert(sizeof(struct vce1_test_fw_signature) ==
	       VCE1_TEST_SIGNATURE_SIZE,
	       "unexpected VCE1 firmware signature size");

static struct amdgpu_device *test_adev;
static struct firmware *test_fw;
static struct amdgpu_bo *test_bo;
static void *test_vcpu;

static int __init vce1_fw_probe_init(void)
{
	struct kprobe kp = {
		.symbol_name = "vce_v1_0_load_fw",
	};
	struct common_firmware_header *hdr;
	struct vce1_test_fw_signature *sign;
	struct device *dev;
	u8 *fw_data;
	typedef int (*load_fw_fn)(struct amdgpu_device *adev);
	load_fw_fn load_fw;
	int ret;

	test_adev = kzalloc(sizeof(*test_adev), GFP_KERNEL);
	test_fw = kzalloc(sizeof(*test_fw), GFP_KERNEL);
	test_bo = kzalloc(sizeof(*test_bo), GFP_KERNEL);
	test_vcpu = kzalloc(VCE1_TEST_BO_SIZE, GFP_KERNEL);
	if (!test_adev || !test_fw || !test_bo || !test_vcpu)
		return -ENOMEM;

	test_fw->size = VCE1_TEST_FW_LEN;
	fw_data = vmalloc(VCE1_TEST_FW_LEN);
	if (!fw_data)
		return -ENOMEM;
	test_fw->data = fw_data;
	memset(fw_data, 0, VCE1_TEST_FW_LEN);

	hdr = (struct common_firmware_header *)test_fw->data;
	hdr->size_bytes = VCE1_TEST_FW_LEN;
	hdr->header_size_bytes = sizeof(*hdr);
	hdr->ucode_size_bytes = VCE1_TEST_UCODE_BYTES;
	hdr->ucode_array_offset_bytes = VCE1_TEST_UCODE_OFFSET;

	sign = (struct vce1_test_fw_signature *)
		(test_fw->data + VCE1_TEST_UCODE_OFFSET);
	sign->offset = 0;
	sign->length = VCE1_TEST_SIGN_LENGTH;
	sign->number = 1;
	sign->val[0].chip_id = 0x01000014; /* CHIP_TAHITI */
	sign->val[0].keyselect = 0x5a5a1234;
	sign->val[0].nonce[0] = 0x11111111;
	sign->val[0].nonce[1] = 0x22222222;
	sign->val[0].nonce[2] = 0x33333333;
	sign->val[0].nonce[3] = 0x44444444;
	sign->val[0].sigval[0] = 0x55555555;
	sign->val[0].sigval[1] = 0x66666666;
	sign->val[0].sigval[2] = 0x77777777;
	sign->val[0].sigval[3] = 0x88888888;

	dev = root_device_register("vce1-fw-probe");
	if (IS_ERR(dev))
		return PTR_ERR(dev);

	test_adev->dev = dev;
	test_adev->asic_type = CHIP_TAHITI;
	test_adev->vce.fw = test_fw;
	test_adev->vce.cpu_addr = test_vcpu;
	test_adev->vce.vcpu_bo = test_bo;
	test_bo->tbo.base.size = VCE1_TEST_BO_SIZE;

	ret = register_kprobe(&kp);
	if (ret) {
		pr_err("VCE_FW_PROBE_KPROBE_FAIL rc=%d\n", ret);
		return ret;
	}
	load_fw = (load_fw_fn)kp.addr;
	unregister_kprobe(&kp);

	pr_err("VCE_FW_PROBE_BEGIN fw_len=%u ucode_offset=%u ucode_bytes=%u signature_size=%u\n",
	       VCE1_TEST_FW_LEN, VCE1_TEST_UCODE_OFFSET,
	       VCE1_TEST_UCODE_BYTES, (unsigned)VCE1_TEST_SIGNATURE_SIZE);
	pr_err("VCE_FW_PROBE_INPUT buggy_len=%u fixed_len=%u vmalloc_start=%px vmalloc_end=%px\n",
	       VCE1_TEST_UCODE_BYTES - 8U,
	       VCE1_TEST_UCODE_BYTES - VCE1_TEST_SIGNATURE_SIZE,
	       fw_data, fw_data + VCE1_TEST_FW_LEN);

	ret = load_fw(test_adev);
	pr_err("VCE_FW_PROBE_RET rc=%d keyselect=0x%x\n",
	       ret, test_adev->vce.keyselect);
	return 0;
}

static void __exit vce1_fw_probe_exit(void)
{
	if (test_vcpu)
		kfree(test_vcpu);
	if (test_bo)
		kfree(test_bo);
	if (test_fw) {
		vfree((void *)test_fw->data);
		kfree(test_fw);
	}
	if (test_adev) {
		if (test_adev->dev)
			root_device_unregister(test_adev->dev);
		kfree(test_adev);
	}
}

module_init(vce1_fw_probe_init);
module_exit(vce1_fw_probe_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Restricted VCE1 firmware load probe");

===== init.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif

static void say(const char *format, ...)
{
	char buffer[4096];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length <= 0)
		return;
	if ((size_t)length >= sizeof(buffer))
		length = (int)sizeof(buffer) - 1;
	(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void power_off(void)
{
	fflush(stdout);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

int main(void)
{
	int fd;
	int rc;
	int saved;

	say("VCE1_RUNNER_BEGIN\n");
	fd = open("/vce1_fw_probe.ko", O_RDONLY | O_CLOEXEC);
	if (fd < 0) {
		say("VCE1_RUNNER_OPEN_FAILED errno=%d\n", errno);
		power_off();
	}
	errno = 0;
	rc = (int)syscall(SYS_finit_module, fd, "", 0);
	saved = errno;
	close(fd);
	say("VCE1_RUNNER_MODULE_LOAD rc=%d errno=%d\n", rc,
	    rc < 0 ? saved : 0);
	sleep(1);
	say("VCE1_RUNNER_END\n");
	power_off();
	return 0;
}
