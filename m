Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28DA606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tUdAbFNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 488E910F8C7;
	Tue, 29 Dec 2026 20:36:11 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010066.outbound.protection.outlook.com [52.101.85.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36F0110F8C7;
 Tue, 29 Dec 2026 20:33:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aor1CCOgTQa6xCXJysajl6SM39YnD5DcIoeFvdsoYHEtTkdGUP10++ITAjEgntMRCfF87BwJ+LAG6ZUMLLSRBFPN8njcGD4XZ7mDv1jrkOhvJfl09Jy63dzCSnt179eDaOjHkWNrEhndgx6MHp5RuV7eR4ClOJYpy02kvYBShGLWkmV+lS0V6p6Jw4tNJ30nY850kynuCuK91HoEXhRUfMTkF6O++MIewMVRkmdTuneNgESdLp3N4avs+Ve8lU/OCYPGrHPDII+DbThLAII1z8AE1AyiNRtp+Tn0J9+fiUGE/Mhpn6tb+mY1EUe6/AthIi1iYa5yDZEl2N/1Mnl8+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SnjCVBAC2VRmPiMeVsB2N+lUSm2p1M3mvYjaEbONPag=;
 b=gwIkznQB2vLXaPYTDCgqHnXd61GealpTX7vdnUDqcTNyHcInzyTz5Nxt3GJ4jfJeZoDficcCqzooDrG8DEGuDiw8+IGyKkb4tADNhrNv9WuCYVvMHlGhVTZ9LFyBW0UtRw40Zc7zhznCNjbPsVwDL8bAW/d3830GeEBIXrBtxbl9qRvPSOoXHuQJjvYKcKyyHPNQtnv9yns8hy9mxdf/+NsPyY+o9i/PwepP9JZ6JlUvY5ElFn2/YuIZmqQMAVFe5ysLHoQ2+qVM6jiFJ48HzSwJcaA/eJ0BaqaoAMwVv6QI/vjt44lsX+I0QOX2oCGnWPRLYEmklHSt99y8KPAVZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SnjCVBAC2VRmPiMeVsB2N+lUSm2p1M3mvYjaEbONPag=;
 b=tUdAbFNk3UJhcZWtNyQNt42OXSO9a1XVEVx1pgtegYdjHOcVSK9c51gQzy3IhMNrnn0zz5HWDlVDvnE4Z1nmjyFGpIA/a+npXlwAu3246HfHKDZAFEHj8gFREl6gCyXSMsDxzw+1MXKLTgaEdCt6TOAFvKUNIH1p+tR6dPm5j6g=
Received: from BYAPR05CA0012.namprd05.prod.outlook.com (2603:10b6:a03:74::24)
 by SJ2PR12MB7847.namprd12.prod.outlook.com (2603:10b6:a03:4d2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 20:33:53 +0000
Received: from PH1PEPF00062F2D.namprd03.prod.outlook.com
 (2603:10b6:a03:74:cafe::88) by BYAPR05CA0012.outlook.office365.com
 (2603:10b6:a03:74::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 20:33:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2D.mail.protection.outlook.com (10.167.243.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 20:33:53 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 14:33:52 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 12:33:51 -0800
Received: from flamewok (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Tue, 29 Dec 2026 14:33:51 -0600
From: <sunpeng.li@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: <amd-gfx@lists.freedesktop.org>, Harry Wentland <harry.wentland@amd.com>, 
 Alex Hung <alex.hung@amd.com>, Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Leo Li <sunpeng.li@amd.com>
Subject: [PATCH i-g-t 3/3] tests/kms_display_reset: add test for display
 across a GPU reset
Date: Tue, 29 Dec 2026 15:33:35 -0500
Message-ID: <20261229203335.58356-4-sunpeng.li@amd.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229203335.58356-1-sunpeng.li@amd.com>
References: <20261229203335.58356-1-sunpeng.li@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2D:EE_|SJ2PR12MB7847:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fa192c0-b045-42cb-c05d-08df65eb0dc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|30052699003|36860700016|376014|1800799024|11063799006|5023799004|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261009221227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: FiO4uX0MAfMftSbz0DH3BX86F3Rn4WSoBr1ZkIqsHO6go0ibPsMgUWXQks/Herpnj2Rc09kcRossVKox63iMAFMKCl2/F6wd4xeaENdHpODJkCWXqp6UPuCRMjyhvyQwfIia4IWrq6rXjqu5fRleNhHpddFpoIS56BYr4SFXtsNFdVhI7ARmXhViMMjWFDFcSWIdBH2FsMgqnTTbMnWelFjuRSdJXlCgL+Si9wKT/cvLLkx3Xj6D7eZfYEPH6UiXhmb8HDFVJ6Pae03mkjQKbyT4rKZIvR1xuv3iVWtDOh5sGiQbc+R6/XRuxqBPdM02b4/DjFRP4gvK91ecfdQuE511tziS1ODRGNBnyj+RGxpsQWjDCSovqCuQYIHLPGDKaUv13t0+0E9eARBtY4yfvZmovJZEinfgFUFOuNXAC/jvkvAUnHnSMB0L3tBslToEZ7DuQ78sBVYj8TPG6n8DtomC6CBLkBEs5bo3HWFZ+gOYRt6a6G9bmB+24TA48XNc2G36xL0YzvcCuXKMtgFK2cgtzT/F0bf059z/IfQJhh8oB1z6jkFe37ykh37xQOYbtJifb+srdwejUV1qLCQ8VYO/qd9igVLJ1k3CmQgfOsBrpHJJoJf5vRq4Zs00alfxVxzUFGC7KcyuQwcLUSrz0Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(30052699003)(36860700016)(376014)(1800799024)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rT3jfUNe57dtkL0F/3fdO+aSb/7M5lxZtlsn6CciXiE4QdZpboZtCC6/rKnExBMvnoQEHWqhIgKlljpVUqeN4EzOi1+A5/jP9D2itpFjHSZ2y6kyMpB8uO2zy8b/eMSJQCbNNkwdLnVmSOEORGhc2dB1WfjTuF26dfWvyUBfm7HX139AbCIuyY8wAoXVshwzYem3UHNj6Z4hO8262QJDRM5JpjjTetXs1qMdTXE/ZPGrVUYOsUmJUbD7EDSEMZjA/94h/UtnVx0KgaHcDKd+f2XinyTZP9U4uS8RaknXd89YB/QKpEVblZwyHAyyNPot4itN2n0rLQYiiQFaM+wL/RJD9GmchyASHKyAFWXd36+NTtuwIAktJHiNemIDu2dRXGVnegs5vgKpmbh5tDnJafc+akWpVkZN3PT5Fgap9Pu83ibcPf2amKPlGbnbgg6O
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:33:53.1400 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fa192c0-b045-42cb-c05d-08df65eb0dc3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7847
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leo Li <sunpeng.li@amd.com>

Add a test for display behaviour across a GPU reset. Each subtest triggers
a reset with igt_force_gpu_reset() and checks what the display side saw:

- vblank-count: the vblank sequence does not go backwards or advance
  further than wall time allows across the reset, and keeps advancing
  after it.
- vblank-wait: a vblank wait started before the reset, and one started
  after it, both succeed. A wait fails with EBUSY if its vblank does not
  arrive within the kernel's 3 second limit. A driver may also end the
  first wait early by turning vblank off for the reset.
- dprx-crc: sink CRC capture survives a reset. Its kernel worker loops on
  drm_crtc_wait_one_vblank(), so the reset lands on that wait. If the
  reset stops vblanks for over a second, the wait times out with a
  warning in dmesg, which does not fail the subtest.
- aux: EDID and DDC/CI reads over I2C-over-AUX, repeated in a child while
  the parent runs several resets, never return data that differs from a
  reference read, never hang, and succeed again after the last reset. The
  connector and pipe CRC must be unchanged afterwards.
- nonblock-flip, async-flip: flips keep being committed while a child
  process runs the reset. Every flip event must arrive, and the final
  frame must match a blocking commit of the same framebuffer.

dprx-crc and aux need a DP or eDP output.

The subtests use generic KMS interfaces, except for the CRC source of
dprx-crc. Only amdgpu is enabled for now, as the test has not been run on
other drivers.

Signed-off-by: Leo Li <sunpeng.li@amd.com>
---
 tests/kms_display_reset.c | 776 ++++++++++++++++++++++++++++++++++++++
 tests/meson.build         |   1 +
 2 files changed, 777 insertions(+)
 create mode 100644 tests/kms_display_reset.c

diff --git a/tests/kms_display_reset.c b/tests/kms_display_reset.c
new file mode 100644
index 000000000..6f916409b
--- /dev/null
+++ b/tests/kms_display_reset.c
@@ -0,0 +1,776 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+/**
+ * TEST: kms display reset
+ * Category: Display
+ * Description: Test display vblank, flip and AUX behaviour across a GPU reset
+ * Driver requirement: amdgpu
+ * Mega feature: General Display Features
+ */
+
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <linux/i2c-dev.h>
+#include <poll.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "igt.h"
+#include "igt_edid.h"
+#include "igt_kmod.h"
+
+/**
+ * SUBTEST: vblank-count
+ * Description: Vblank sequence stays monotonic and bounded across a GPU reset
+ *
+ * SUBTEST: vblank-wait
+ * Description: Vblank waits that start before or after a GPU reset return
+ *
+ * SUBTEST: dprx-crc
+ * Description: In-kernel one-vblank waits from sink CRC capture survive a GPU
+ *              reset
+ *
+ * SUBTEST: aux
+ * Description: I2C-over-AUX transactions racing GPU resets never corrupt or
+ *              hang
+ *
+ * SUBTEST: nonblock-flip
+ * Description: Nonblocking flips complete across a GPU reset
+ *
+ * SUBTEST: async-flip
+ * Description: Async flips complete across a GPU reset
+ */
+
+IGT_TEST_DESCRIPTION("Test display vblank, flip and AUX behaviour across a GPU reset");
+
+/*
+ * Limit for a flip to be accepted, and again for its completion event. A flip
+ * can stall for the whole reset, so this must be longer than a reset.
+ */
+#define FLIP_DONE_TIMEOUT_MS	10000
+
+/* Flips to complete before the reset starts, and again after it is done. */
+#define FLIPS_AROUND_RESET	16
+
+/*
+ * Frames the vblank counter may exceed the measured reset time by. The counter
+ * and the clock are not sampled at the same instant.
+ */
+#define VBLANK_SLACK_FRAMES	3
+
+/* How long to wait for a first sink CRC before skipping the output. */
+#define DPRX_CRC_PROBE_MS	2000
+
+/*
+ * The aux subtest races I2C-over-AUX transfers against AUX_RESETS resets. The
+ * gap before each reset lets some transfers succeed in between. At least one
+ * must succeed in the AUX_RECOVERY_S after the last reset.
+ */
+#define AUX_RESETS		5
+#define AUX_RESET_GAP_MS	500
+#define AUX_RECOVERY_S		5
+
+/*
+ * Fail a transfer that takes longer than this. It has to finish first, signals
+ * cannot interrupt one that is stuck in the kernel.
+ */
+#define AUX_XFER_TIMEOUT_S	10
+
+/* Failed transfers are counted per errno. The highest one is EHWPOISON, 133. */
+#define AUX_ERRNO_SLOTS		140
+
+/* I2C address of the EDID, from the VESA E-DDC standard. */
+#define EDID_I2C_ADDR		0x50
+
+/*
+ * From the VESA DDC/CI and MCCS standards: the monitor's I2C address, the
+ * brightness control code, and the wait between a request and its reply.
+ */
+#define DDC_CI_I2C_ADDR		0x37
+#define DDC_CI_VCP_BRIGHTNESS	0x10
+#define DDC_CI_REPLY_DELAY_US	(40 * 1000)
+
+enum aux_xfer {
+	AUX_XFER_EDID,
+	AUX_XFER_DDC_CI,
+};
+
+/* Counters the AUX child shares with the parent. */
+struct aux_stats {
+	/* Written by the parent while the child reads them. */
+	int stop;
+	int64_t last_reset_end_ns;
+	uint64_t ok;
+	uint64_t mismatch;
+	uint64_t ok_after_last_reset;
+	uint64_t errors[AUX_ERRNO_SLOTS];
+	int64_t max_xfer_ns;
+};
+
+typedef struct data {
+	igt_display_t display;
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+	igt_plane_t *primary;
+	igt_pipe_crc_t *pipe_crc;
+	struct igt_fb fb[2];
+	int fd;
+} data_t;
+
+static int64_t now_ns(void)
+{
+	struct timespec ts;
+
+	igt_assert_eq(clock_gettime(CLOCK_MONOTONIC, &ts), 0);
+
+	return (int64_t)ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
+}
+
+/*
+ * Start a GPU reset in a child process and return a pipe that hangs up when
+ * the reset is done, even if the child failed. See gpu_reset_done().
+ */
+static int gpu_reset_async(int drm_fd)
+{
+	int fds[2]; /* pipe: [0] is the read end, [1] is the write end */
+
+	igt_assert_eq(pipe(fds), 0);
+	igt_fork(child, 1) {
+		close(fds[0]);
+		igt_force_gpu_reset(drm_fd);
+		/* The last write end closes here, which hangs up the pipe. */
+		close(fds[1]);
+	}
+	/* Drop our write end, or the pipe would never hang up. */
+	close(fds[1]);
+
+	return fds[0];
+}
+
+/* Wait up to timeout_ms for the reset behind pipe_fd. Returns true once done. */
+static bool gpu_reset_done(int pipe_fd, int timeout_ms)
+{
+	struct pollfd pfd = { .fd = pipe_fd, .events = POLLIN };
+	int ret = poll(&pfd, 1, timeout_ms);
+
+	igt_assert(ret >= 0 || errno == EINTR);
+
+	return ret > 0;
+}
+
+static unsigned int vblank_seq(data_t *data)
+{
+	return kmstest_get_vblank(data->fd, data->crtc->crtc_index, 0);
+}
+
+static unsigned int refresh_hz(data_t *data)
+{
+	int vrefresh = data->output->config.default_mode.vrefresh;
+
+	return vrefresh > 0 ? vrefresh : 60;
+}
+
+static void set_primary_blocking(data_t *data, struct igt_fb *fb)
+{
+	igt_plane_set_fb(data->primary, fb);
+	igt_display_commit_atomic(&data->display, 0, NULL);
+}
+
+/* Non-blocking commit, retried while the previous one is still pending. */
+static int commit_nonblock(data_t *data, struct igt_fb *fb, uint32_t flags)
+{
+	int ret;
+
+	igt_plane_set_fb(data->primary, fb);
+	igt_set_timeout(FLIP_DONE_TIMEOUT_MS / 1000, "Scheduling page flip");
+	do {
+		ret = igt_display_try_commit_atomic(&data->display,
+						    DRM_MODE_ATOMIC_NONBLOCK |
+						    DRM_MODE_PAGE_FLIP_EVENT |
+						    flags,
+						    NULL);
+	} while (ret == -EBUSY);
+	igt_reset_timeout();
+
+	return ret;
+}
+
+static bool output_is_dp(igt_output_t *output)
+{
+	uint32_t type = output->config.connector->connector_type;
+
+	return type == DRM_MODE_CONNECTOR_DisplayPort || type == DRM_MODE_CONNECTOR_eDP;
+}
+
+/* Light up the first connected output, or the first DP or eDP one. */
+static void setup_output(data_t *data, bool dp_only)
+{
+	igt_display_t *display = &data->display;
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+
+	for_each_crtc_with_valid_output(display, crtc, output) {
+		if (!data->output && (!dp_only || output_is_dp(output))) {
+			data->output = output;
+			data->crtc = crtc;
+		}
+	}
+
+	igt_require_f(data->output, "no connected %soutput\n", dp_only ? "DP or eDP " : "");
+	igt_output_set_crtc(data->output, data->crtc);
+	data->primary = igt_crtc_get_plane_type(data->crtc, DRM_PLANE_TYPE_PRIMARY);
+	data->pipe_crc = igt_crtc_crc_new(data->crtc, IGT_PIPE_CRC_SOURCE_AUTO);
+
+	igt_create_color_fb(data->fd, data->output->config.default_mode.hdisplay,
+			    data->output->config.default_mode.vdisplay,
+			    DRM_FORMAT_XRGB8888, 0, 1.0, 0.0, 0.0, &data->fb[0]);
+	igt_create_color_fb(data->fd, data->output->config.default_mode.hdisplay,
+			    data->output->config.default_mode.vdisplay,
+			    DRM_FORMAT_XRGB8888, 0, 0.0, 0.0, 1.0, &data->fb[1]);
+
+	igt_plane_set_fb(data->primary, &data->fb[0]);
+	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
+}
+
+static void cleanup_output(data_t *data)
+{
+	igt_display_reset(&data->display);
+	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
+
+	igt_pipe_crc_free(data->pipe_crc);
+	data->pipe_crc = NULL;
+	igt_remove_fb(data->fd, &data->fb[0]);
+	igt_remove_fb(data->fd, &data->fb[1]);
+	data->output = NULL;
+	data->crtc = NULL;
+}
+
+/*
+ * The vblank sequence must not move backwards across a reset, and must not
+ * advance faster than wall time allows. The counter must also keep moving
+ * after the reset returns.
+ */
+static void test_vblank_count(data_t *data)
+{
+	unsigned int seq0, seq1, seq2;
+	int64_t t0, t1;
+	int64_t max_frames;
+
+	seq0 = vblank_seq(data);
+
+	t0 = now_ns();
+	igt_force_gpu_reset(data->fd);
+	t1 = now_ns();
+
+	seq1 = vblank_seq(data);
+
+	igt_assert_f(seq1 >= seq0,
+		     "vblank sequence went backwards across the reset: %u -> %u\n",
+		     seq0, seq1);
+
+	max_frames = (t1 - t0) * (int64_t)refresh_hz(data) / NSEC_PER_SEC + VBLANK_SLACK_FRAMES;
+	igt_assert_f((int64_t)(seq1 - seq0) <= max_frames,
+		     "vblank advanced %u frames across the reset, wall time allows %" PRId64 "\n",
+		     seq1 - seq0, max_frames);
+
+	/* A frozen counter that never restarts would pass the checks above. */
+	igt_set_timeout(10, "vblank counter stalled after the reset");
+	igt_wait_for_vblank_count(data->crtc, 3);
+	igt_reset_timeout();
+
+	seq2 = vblank_seq(data);
+	igt_assert_f(seq2 > seq1, "vblank counter did not advance after the reset: %u -> %u\n",
+		     seq1, seq2);
+}
+
+/*
+ * A vblank wait started before the reset and one started after it must both
+ * succeed. The kernel fails a wait with EBUSY if its vblank does not arrive
+ * within 3 seconds. It also ends a wait early, with success, if the driver
+ * turns vblank off for the reset. The second wait checks that vblanks are back.
+ */
+static void test_vblank_wait(data_t *data)
+{
+	/*
+	 * drm_wait_vblank() gives up after 3 seconds and returns -EBUSY, and
+	 * the counter may not advance while the reset runs, which can take over
+	 * 1.5 seconds. Half a second of frames still spans the reset, which
+	 * starts 100 ms in, and leaves room under the cap, so a working
+	 * interrupt returns 0 and a lost one returns EBUSY.
+	 */
+	const int wait_frames = refresh_hz(data) / 2;
+
+	igt_fork(child, 1) {
+		igt_set_timeout(30, "vblank wait did not return across the reset");
+		igt_wait_for_vblank_count(data->crtc, wait_frames);
+		igt_reset_timeout();
+	}
+
+	/* Let the child reach the wait before the reset runs. */
+	usleep(100 * 1000);
+	igt_force_gpu_reset(data->fd);
+	igt_waitchildren();
+
+	igt_set_timeout(10, "vblank wait after the reset did not return");
+	igt_wait_for_vblank_count(data->crtc, 3);
+	igt_reset_timeout();
+}
+
+/*
+ * Skip unless the sink returns CRCs. igt_pipe_crc_start() fails the test on a
+ * sink without CRC support, and userspace can only read the sink's DPCD if the
+ * kernel has CONFIG_DRM_DISPLAY_DP_AUX_CHARDEV, so start a capture here and see
+ * if anything arrives.
+ */
+static void require_dprx_crc(data_t *data)
+{
+	const char *src = AMDGPU_PIPE_CRC_SOURCE_DPRX;
+	struct pollfd pfd = { .events = POLLIN };
+	char path[64];
+	int dir, ctl, ret;
+
+	dir = igt_debugfs_dir(data->fd);
+	igt_assert_fd(dir);
+
+	snprintf(path, sizeof(path), "crtc-%d/crc/control", data->crtc->crtc_index);
+	ctl = openat(dir, path, O_WRONLY);
+	igt_assert_fd(ctl);
+	ret = write(ctl, src, strlen(src));
+	close(ctl);
+	igt_require_f(ret == strlen(src), "kernel has no %s CRC source\n", src);
+
+	snprintf(path, sizeof(path), "crtc-%d/crc/data", data->crtc->crtc_index);
+	pfd.fd = openat(dir, path, O_RDONLY | O_NONBLOCK);
+	close(dir);
+	igt_require_f(pfd.fd >= 0, "%s cannot capture sink CRCs\n", data->output->name);
+
+	ret = poll(&pfd, 1, DPRX_CRC_PROBE_MS);
+	close(pfd.fd);
+	igt_require_f(ret == 1, "%s sent no sink CRC within %d ms\n",
+		      data->output->name, DPRX_CRC_PROBE_MS);
+}
+
+/*
+ * Capture sink CRCs across a reset. This is partly a white box test: it tries
+ * to trigger the "vblank wait timed out" warning in drm_crtc_wait_one_vblank(),
+ * which waits up to 1 second for a vblank:
+ * https://elixir.bootlin.com/linux/v7.4/C/ident/drm_crtc_wait_one_vblank
+ *
+ * The kernel's DP CRC worker loops on that wait for as long as the capture is
+ * open, so the reset always lands on it. A reset that stops vblanks for more
+ * than 1 second triggers the warning. The worker ignores the timeout, so the
+ * subtest can still pass, and the warning is only visible in dmesg.
+ *
+ * To fix the warning, the driver needs to turn vblank off before the reset and
+ * back on after it, with the modeset locks held so that this cannot race with
+ * atomic commits. Taking those locks during a reset is hard, because it can
+ * deadlock with a dma_fence_wait() done while holding them. Sima Vetter
+ * explains the problem here:
+ * https://lists.freedesktop.org/archives/amd-gfx/2020-June/050293.html
+ */
+static void test_dprx_crc(data_t *data)
+{
+	igt_crc_t ref_crc, new_crc;
+	igt_pipe_crc_t *dprx;
+	bool ref_valid = false;
+	int reset_fd;
+
+	require_dprx_crc(data);
+
+	dprx = igt_crtc_crc_new(data->crtc, AMDGPU_PIPE_CRC_SOURCE_DPRX);
+	igt_pipe_crc_start(dprx);
+	igt_pipe_crc_get_single(dprx, &ref_crc);
+	for (int i = 0; i < ref_crc.n_words; i++)
+		ref_valid |= ref_crc.crc[i] != 0;
+
+	/* Keep reading, the kernel logs an error if its CRC buffer fills up. */
+	reset_fd = gpu_reset_async(data->fd);
+	do {
+		igt_pipe_crc_drain(dprx);
+	} while (!gpu_reset_done(reset_fd, 10));
+	close(reset_fd);
+	igt_waitchildren();
+
+	/*
+	 * Closing the capture waits for the worker, and signals can't interrupt
+	 * that. The timeout fails a slow stop. A stuck worker hangs the test here.
+	 */
+	igt_set_timeout(10, "sink CRC worker did not stop after the reset");
+	igt_pipe_crc_stop(dprx);
+	igt_reset_timeout();
+
+	/* The sink can lose its CRC setup in the reset, so start again. */
+	igt_pipe_crc_start(dprx);
+	igt_pipe_crc_get_single(dprx, &new_crc);
+	igt_pipe_crc_stop(dprx);
+	igt_pipe_crc_free(dprx);
+
+	/* Some panels report zero whatever the frame shows. */
+	if (ref_valid)
+		igt_assert_crc_equal(&ref_crc, &new_crc);
+	else
+		igt_info("%s reports an all-zero sink CRC, not comparing it\n",
+			 data->output->name);
+}
+
+/*
+ * Open the I2C-over-AUX adapter of the connector. DRM registers it under the
+ * connector's sysfs directory, unlike the native DDC adapter behind the ddc
+ * link, so its transfers go through the driver's drm_dp_aux transfer hook.
+ */
+static int open_aux_i2c(data_t *data)
+{
+	char path[32];
+	struct dirent *ent;
+	int dir_fd, bus = -1;
+	DIR *dir;
+
+	dir_fd = igt_connector_sysfs_open(data->fd, data->output->config.connector);
+	igt_assert_fd(dir_fd);
+	dir = fdopendir(dir_fd);
+	igt_assert(dir);
+	while ((ent = readdir(dir)))
+		if (sscanf(ent->d_name, "i2c-%d", &bus) == 1)
+			break;
+	closedir(dir);
+	igt_require_f(bus >= 0, "%s has no I2C-over-AUX adapter\n", data->output->name);
+
+	/* Make sure the /dev/i2c-* files exist */
+	igt_require(igt_kmod_load("i2c-dev", NULL) == 0);
+
+	snprintf(path, sizeof(path), "/dev/i2c-%d", bus);
+	return open(path, O_RDWR);
+}
+
+static int i2c_set_addr(int fd, int addr)
+{
+	return ioctl(fd, I2C_SLAVE, addr) ? -errno : 0;
+}
+
+/* EDID block 0, as a connector reprobe or edid-decode reads it. */
+static int aux_read_edid(int fd, uint8_t *buf)
+{
+	uint8_t offset = 0;
+	int ret;
+
+	ret = i2c_set_addr(fd, EDID_I2C_ADDR);
+	if (ret)
+		return ret;
+	if (write(fd, &offset, 1) != 1)
+		return -errno;
+	if (read(fd, buf, EDID_BLOCK_SIZE) != EDID_BLOCK_SIZE)
+		return -errno;
+	return EDID_BLOCK_SIZE;
+}
+
+/* XOR of the address byte and every message byte before the checksum. */
+static uint8_t ddc_ci_checksum(uint8_t addr, const uint8_t *msg, int len)
+{
+	uint8_t chk = addr;
+
+	for (int i = 0; i < len; i++)
+		chk ^= msg[i];
+
+	return chk;
+}
+
+/*
+ * DDC/CI Get VCP Feature for brightness, as libddcutil sends when the desktop
+ * reads an external monitor's brightness. Returns the current value, -EPROTO
+ * for an invalid reply, or another negative errno if the transfer failed.
+ *
+ * See section 4.3 of the VESA DDC/CI standard, version 1.1.
+ */
+static int aux_read_ddc_ci_brightness(int fd)
+{
+	uint8_t req[5] = {
+		0x51,			/* source address: host */
+		0x80 | 2,		/* length: opcode and VCP code */
+		0x01,			/* opcode: Get VCP Feature */
+		DDC_CI_VCP_BRIGHTNESS,	/* VCP code: the control to read */
+		0,			/* checksum, set below */
+	};
+	uint8_t reply[11];
+	int ret;
+
+	/* Checksums include the address byte, which the I2C adapter sends. */
+	req[4] = ddc_ci_checksum(DDC_CI_I2C_ADDR << 1, req, 4);
+
+	ret = i2c_set_addr(fd, DDC_CI_I2C_ADDR);
+	if (ret)
+		return ret;
+	if (write(fd, req, sizeof(req)) != sizeof(req))
+		return -errno;
+	usleep(DDC_CI_REPLY_DELAY_US);
+	if (read(fd, reply, sizeof(reply)) != sizeof(reply))
+		return -errno;
+
+	/* The reply's checksum uses the host's virtual address, 0x50. */
+	if (reply[10] != ddc_ci_checksum(0x50, reply, 10) ||
+	    reply[2] != 0x02 ||			/* opcode: VCP Feature reply */
+	    reply[3] != 0x00 ||			/* result code: no error */
+	    reply[4] != DDC_CI_VCP_BRIGHTNESS)	/* VCP code */
+		return -EPROTO;
+
+	return reply[8] << 8 | reply[9];	/* current value */
+}
+
+/*
+ * One transaction. Returns 0 if the reply matches the reference, 1 if it
+ * does not, or a negative errno if the transfer failed.
+ */
+static int aux_xfer_once(int fd, enum aux_xfer xfer, const uint8_t *ref_edid, int ref_brightness)
+{
+	uint8_t edid[EDID_BLOCK_SIZE];
+	int ret;
+
+	if (xfer == AUX_XFER_EDID) {
+		ret = aux_read_edid(fd, edid);
+		if (ret < 0)
+			return ret;
+		return memcmp(edid, ref_edid, EDID_BLOCK_SIZE) ? 1 : 0;
+	}
+
+	ret = aux_read_ddc_ci_brightness(fd);
+	if (ret < 0)
+		return ret;
+	return ret == ref_brightness ? 0 : 1;
+}
+
+static void aux_child_loop(int fd, enum aux_xfer xfer, const uint8_t *ref_edid,
+			   int ref_brightness, struct aux_stats *stats)
+{
+	while (!READ_ONCE(stats->stop)) {
+		int64_t t0, dt;
+		int ret;
+
+		igt_set_timeout(AUX_XFER_TIMEOUT_S, "I2C-over-AUX transfer did not return");
+		t0 = now_ns();
+		ret = aux_xfer_once(fd, xfer, ref_edid, ref_brightness);
+		dt = now_ns() - t0;
+		igt_reset_timeout();
+
+		if (dt > stats->max_xfer_ns)
+			stats->max_xfer_ns = dt;
+
+		if (ret == 0) {
+			int64_t last_reset = READ_ONCE(stats->last_reset_end_ns);
+
+			stats->ok++;
+			if (last_reset && t0 > last_reset)
+				stats->ok_after_last_reset++;
+		} else if (ret == 1) {
+			stats->mismatch++;
+		} else {
+			stats->errors[min(-ret, AUX_ERRNO_SLOTS - 1)]++;
+		}
+	}
+}
+
+/*
+ * Repeat an I2C-over-AUX transaction on the connector in a child while the
+ * parent runs AUX_RESETS GPU resets. Transfers can fail during a reset, but no
+ * reply may differ from the reference read before the first reset, no
+ * transfer may hang, and transfers must succeed again after the last reset.
+ */
+static void test_aux(data_t *data, enum aux_xfer xfer)
+{
+	uint8_t ref_edid[EDID_BLOCK_SIZE] = {};
+	int fd, ref_brightness = -1, ret;
+	igt_crc_t ref_crc, new_crc;
+	drmModeConnector *conn;
+	struct aux_stats *stats;
+
+	igt_pipe_crc_collect_crc(data->pipe_crc, &ref_crc);
+
+	fd = open_aux_i2c(data);
+	igt_require_f(fd >= 0, "cannot open the I2C-over-AUX adapter\n");
+
+	if (xfer == AUX_XFER_EDID) {
+		ret = aux_read_edid(fd, ref_edid);
+		igt_require_f(ret == EDID_BLOCK_SIZE, "EDID read failed: %d\n", ret);
+	} else {
+		/* DDC/CI replies are occasionally malformed; allow a few tries. */
+		for (int i = 0; i < 5; i++) {
+			ref_brightness = aux_read_ddc_ci_brightness(fd);
+			if (ref_brightness >= 0)
+				break;
+			usleep(50 * 1000);
+		}
+		igt_require_f(ref_brightness >= 0, "monitor does not answer DDC/CI: %d\n",
+			      ref_brightness);
+	}
+
+	stats = mmap(NULL, sizeof(*stats), PROT_READ | PROT_WRITE,
+		     MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	igt_assert(stats != MAP_FAILED);
+	memset(stats, 0, sizeof(*stats));
+
+	igt_fork(child, 1)
+		aux_child_loop(fd, xfer, ref_edid, ref_brightness, stats);
+
+	for (int i = 0; i < AUX_RESETS; i++) {
+		usleep(AUX_RESET_GAP_MS * 1000);
+		igt_force_gpu_reset(data->fd);
+		WRITE_ONCE(stats->last_reset_end_ns, now_ns());
+	}
+	sleep(AUX_RECOVERY_S);
+	WRITE_ONCE(stats->stop, 1);
+	igt_waitchildren();
+	close(fd);
+
+	igt_info("%s: %" PRIu64 " ok, %" PRIu64 " ok after the last reset, %" PRIu64
+		 " mismatched, slowest transfer %.1f ms\n",
+		 xfer == AUX_XFER_EDID ? "EDID" : "DDC/CI",
+		 stats->ok, stats->ok_after_last_reset, stats->mismatch,
+		 stats->max_xfer_ns / 1e6);
+	for (int e = 1; e < AUX_ERRNO_SLOTS; e++)
+		if (stats->errors[e])
+			igt_info("  errno %d (%s): %" PRIu64 "\n",
+				 e, strerror(e), stats->errors[e]);
+
+	igt_assert_f(stats->mismatch == 0, "%" PRIu64 " replies differed from the reference\n",
+		     stats->mismatch);
+	igt_assert_f(stats->ok_after_last_reset > 0,
+		     "no transfer succeeded in the %d s after the last reset\n", AUX_RECOVERY_S);
+
+	/* The resets' own link training must not have been disturbed. */
+	conn = drmModeGetConnectorCurrent(data->fd, data->output->config.connector->connector_id);
+	igt_assert(conn);
+	igt_assert_eq(conn->connection, DRM_MODE_CONNECTED);
+	drmModeFreeConnector(conn);
+	igt_pipe_crc_collect_crc(data->pipe_crc, &new_crc);
+	igt_assert_crc_equal(&ref_crc, &new_crc);
+
+	munmap(stats, sizeof(*stats));
+}
+
+/*
+ * Keep one flip outstanding at a time so every event accounts for exactly
+ * one accepted commit. A flip may stall until recovery finishes.
+ */
+static void flip_once(data_t *data, uint32_t flags, int i)
+{
+	int ret;
+
+	ret = commit_nonblock(data, &data->fb[(i + 1) % 2], flags);
+	if (ret == -EINVAL && i == 0 && (flags & DRM_MODE_PAGE_FLIP_ASYNC))
+		igt_skip("Async page flip is not supported on this plane\n");
+	igt_assert_eq(ret, 0);
+	igt_debug("Waiting for flip %d\n", i);
+	kmstest_wait_for_pageflip_timeout(data->fd, FLIP_DONE_TIMEOUT_MS * 1000);
+}
+
+static void test_flip(data_t *data, uint32_t flags)
+{
+	igt_crc_t drained_crc, ref_crc;
+	int reset_fd, i;
+
+	for (i = 0; i < FLIPS_AROUND_RESET; i++)
+		flip_once(data, flags, i);
+
+	reset_fd = gpu_reset_async(data->fd);
+	do {
+		flip_once(data, flags, i++);
+	} while (!gpu_reset_done(reset_fd, 0));
+	close(reset_fd);
+	igt_waitchildren();
+
+	for (int n = 0; n < FLIPS_AROUND_RESET; n++)
+		flip_once(data, flags, i++);
+
+	/* Don't sample a torn frame from the last async flip. */
+	if (flags & DRM_MODE_PAGE_FLIP_ASYNC)
+		igt_wait_for_vblank_count(data->crtc, 1);
+	igt_pipe_crc_collect_crc(data->pipe_crc, &drained_crc);
+	set_primary_blocking(data, &data->fb[i % 2]);
+	igt_pipe_crc_collect_crc(data->pipe_crc, &ref_crc);
+	igt_assert_crc_equal(&ref_crc, &drained_crc);
+}
+
+int igt_main()
+{
+	data_t data;
+
+	igt_skip_on_simulation();
+
+	memset(&data, 0, sizeof(data));
+
+	igt_fixture() {
+		/*
+		 * igt_force_gpu_reset() does nothing on a driver it does not
+		 * know, and the test would pass. Only list drivers that it can
+		 * reset and that this test was run on.
+		 */
+		data.fd = drm_open_driver_master(DRIVER_AMDGPU);
+		igt_require_pipe_crc(data.fd);
+
+		kmstest_set_vt_graphics_mode();
+
+		igt_display_require(&data.display, data.fd);
+		igt_require(data.display.is_atomic);
+		igt_display_require_output(&data.display);
+	}
+
+	igt_describe("Vblank sequence stays monotonic and bounded across a GPU reset");
+	igt_subtest("vblank-count") {
+		setup_output(&data, false);
+		test_vblank_count(&data);
+		cleanup_output(&data);
+	}
+
+	igt_describe("Vblank waits that start before or after a GPU reset return");
+	igt_subtest("vblank-wait") {
+		setup_output(&data, false);
+		test_vblank_wait(&data);
+		cleanup_output(&data);
+	}
+
+	igt_describe("In-kernel one-vblank waits from sink CRC capture survive a GPU reset");
+	igt_subtest("dprx-crc") {
+		setup_output(&data, true);
+		test_dprx_crc(&data);
+		cleanup_output(&data);
+	}
+
+	igt_describe("I2C-over-AUX transactions racing GPU resets never corrupt or hang");
+	igt_subtest_with_dynamic("aux") {
+		igt_dynamic("edid") {
+			setup_output(&data, true);
+			test_aux(&data, AUX_XFER_EDID);
+			cleanup_output(&data);
+		}
+		igt_dynamic("ddc-ci-brightness") {
+			setup_output(&data, true);
+			test_aux(&data, AUX_XFER_DDC_CI);
+			cleanup_output(&data);
+		}
+	}
+
+	igt_describe("Nonblocking flips complete across a GPU reset");
+	igt_subtest("nonblock-flip") {
+		setup_output(&data, false);
+		test_flip(&data, 0);
+		cleanup_output(&data);
+	}
+
+	igt_describe("Async flips complete across a GPU reset");
+	igt_subtest("async-flip") {
+		setup_output(&data, false);
+		test_flip(&data, DRM_MODE_PAGE_FLIP_ASYNC);
+		cleanup_output(&data);
+	}
+
+	igt_fixture() {
+		igt_display_fini(&data.display);
+		drm_close_driver(data.fd);
+	}
+}
diff --git a/tests/meson.build b/tests/meson.build
index e45a958e7..0460bd780 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -35,6 +35,7 @@ test_progs = [
 	'kms_debugfs',
 	'kms_dither',
 	'kms_display_modes',
+	'kms_display_reset',
 	'kms_dp_aux_dev',
 	'kms_explicit_fence',
 	'kms_feature_discovery',
-- 
2.98.0

