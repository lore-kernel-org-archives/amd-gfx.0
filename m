Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02CE606A321
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PV5CvNmv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AC6310F04B;
	Mon,  7 Dec 2026 08:29:15 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012035.outbound.protection.outlook.com [52.101.53.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDBFD10E0F2
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 08:29:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vlxegdighuSuFA1HXs+omenVVo6azgA4OMRHa54xfdNcVLURaPMmTSYVBfvBYGF8bQtL3I40ZGt6gIdCikteNVa0xf0enESHnbvEW90u+dd6zRX8Y5kGXu1i4i3SxwIP3Wnj7/FOG3pu5qS5mnEaw1WGvOvchM2mFrz87Y38oITq00mJYD0BAh3g6Hb7BMU1OqmI9ExGaCsb81vvRwIIQXXYl0OCBlniElxzr4QLFks7wHAp0MYv5j8gtpP5JvANsqJ66nc/yJsBsCtKqCubhRHbLBwvef6pgFmlHAAYvvWH8ZxxEcv6sfBOekD1xnH8IFl0tJ3nCB4TX3mlbLwA/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6hD5uaFEeczh8A6HPr0TAtExBc8vf0BdEstVzXxZLHs=;
 b=GvjEewKX2GSyDXbYKZaIUVxfl0xEPzUZD6hWSQrs7Sff4rsnlJWPMwQPO+R2I0Zj0sfK44VdVHTRT6HyjM6Nr2QI+iyaZX9OXQX3YV3344Z0XudZcJCn53bwcO+//5WibhB53MytoH4yFXnmoweD3BF3E8wev9F77OMvgocJFJK7Qny0315AzmMRi4nyQJ2GgUvt/2QKbGddFVqUI4p5QE0eO8UuXK4+iEWcHKLA70k8quSkL2NoEL1IjMACNe+kfrsH00Spg4oLrLZfkcUnHBjIGUf6axmiGxncJozbVMyJIocI+p3T4bb9hR+77i7NYya/ghlU+SrWsz0kVwIP1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6hD5uaFEeczh8A6HPr0TAtExBc8vf0BdEstVzXxZLHs=;
 b=PV5CvNmvu4+XZIuNXOc5a/Bg37A+Ob3VoLn7zyPO2OJmtmeH2b2hY7sROpQBsL7BpUBqJzOH24Sta47Gbsv81z+EogUavVOjckquFvb0oLHgXYsNna0DDZL7rEG4rMyYpHZdJcKckR63sMWjLd+rSgtDB+UYsfdPoTolND0ezLU=
Received: from BL0PR05CA0007.namprd05.prod.outlook.com (2603:10b6:208:91::17)
 by DSWPR12MB999129.namprd12.prod.outlook.com (2603:10b6:8:36d::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:29:02 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:208:91:cafe::21) by BL0PR05CA0007.outlook.office365.com
 (2603:10b6:208:91::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 08:29:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 08:29:01 +0000
Received: from yifan.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 02:28:59 -0600
From: Yifan Zhang <yifan1.zhang@amd.com>
To: <bhelgaas@google.com>, <Alexander.Deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, Yifan Zhang <yifan1.zhang@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
Subject: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe switch
 upstream port
Date: Mon, 7 Dec 2026 16:28:44 +0800
Message-ID: <20261207082844.3937459-1-yifan1.zhang@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|DSWPR12MB999129:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b961608-4a32-4b43-a14f-08df543c25ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2owCR2q5jkIGUvp51I5L/t2vGSUJZsB5UKH8vLS1SCn3Lwk+p6wtHwaPZX8Ftm8OW2nr1c4mzVGo57tI2qHDACP3RlLVkurhk6AU/udj4zxKCO8eIj2SdL25EVtkXCA7osOLu/o+j6VmEtn/ih4iw+mMPs2XAbnPLgEC5inPVYLzvZgPcnKF3VoDlesLwgE/QkjIxsnSIasDcIhLDEggJnRsuhW0RkSKaNkdfcJd6FCsCKb24MqJTL7tRDGPH2tWNCos5meyXO6JyssxutOyCa9hh5K9bw+4Qscm1gsocFRtNXEPgS4llBbCjK6tH4+WkfyioUdMnw8hDTnrrea9qQjaHxktBUdsnm3mf0iCiK7oQLaRJ2Pc3B0ECdCiZIT0Ek8E5tQKuVlsthLwD/02aqiL/9OX125DK0jTZZqbAFBWjsYYEY7f+wIiDpDfd23X2GTN1W2x3ATuV/dubcJM2LkSx3+dHaINqHnlg+tMJ6Z6t8AS2eihbKtKjUBnEnRxMrGURI59dMwHHHBdkd72RxEbRLN4wZuKCSS7tN/Yo4LjYjQljwJhyl64qBDJ17gtMaWcIo9kQLG/msF9HakWKTOzPe+8miBbNJJjVHpea92db5SFcuxNHG+wdraeogUTKMKlwDOUEbPbTo8epunBQF98OZVkUFgfVLPw0lg2FEc70aYetrvSoa0lNa/ajJqMmoQ098lmGMo2C4/fqBYCMw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4xaf5E93ObQeHPwXelEfztl8zhCmMNEuL/t2uVwg2cYCq8LrfgV/jcsVzo9PDdbt4wgFUyN4ISkOAJ7xjYVy0tyvo6gRKgACRF3rhdrVNCd05sSBi4yWGz8Qxk53mvwZQuOl177RtPCqF3Xxs3ZZAdEY47Jjx2pvdvk8gpG+/zg48IVXKQDE4uDdrmFDeT4ZvkK0DuCQOhplLUCsBDdzcBd9k+gUoQK56KrSqFdoivmTVgcK9iN0AkifahcnOcWz8SxYdHkK3hjDkiMUqRn4fll29GszTZeQfCxKJZVtAlBy1tuNuLtnQu76LBWeFyN8/mSZhHQw62aUmi+PcINFY+ixmvQqVrebtIeOgeg8N2m8u8fxjwa0XLh6b0oRQ/8aO88SyLMdO8Gl+civf+wkj32BCq4ypn1R3ptvvsMqMzp7fkhsRzsDoohVyAI+3Vjn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:29:01.7280 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b961608-4a32-4b43-a14f-08df543c25ba
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR12MB999129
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
fast enough when the link above the switch upstream port [1002:1478]
exits L1.  The link enters L1 whenever that port is in D3hot and exits
it for any traffic, so putting the port into D3hot can hang the system.

Do not put the port into D3 at runtime.  It can still runtime suspend:
the PCI core then saves its config space and sets up wakeup as usual,
but leaves it in D0. System suspend is not affected due to different
power sequence and still uses D3.

Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index b09f27f7846f..b83f8c077544 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
 
+/*
+ * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock fast
+ * enough when the link above the switch upstream port [1002:1478] exits L1.
+ * The link enters L1 whenever that port is in D3hot and exits it for any
+ * traffic, so putting the port into D3hot can hang the system.
+ *
+ * Do not put the port into D3 at runtime.  It can still runtime suspend: the
+ * PCI core then saves its config space and sets up wakeup as usual, but
+ * leaves it in D0.  System suspend is not affected and still uses D3.
+ *
+ * The switch has the same device ID on all Navi cards, so the affected ones
+ * are identified by the major and minor revision of the port, which are the
+ * upper and lower nibble of the PCI Revision ID.
+ */
+#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
+#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
+
+static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev)
+{
+	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
+	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
+
+	/* gfx v12 sw.us revision id 2.4 - 2.5 */
+	return major == 2 && minor >= 4 && minor <= 5;
+}
+
+/* Only log that the quirk applies, the suspend fixup below handles the flag */
+static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
+{
+	if (!quirk_amd_gfx12_swus_match(pdev))
+		return;
+
+	pci_info(pdev,
+		 "Switch upstream port (rev %lu.%lu), disabling runtime D3\n",
+		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
+		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
+}
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
+
+/*
+ * pci_fixup_suspend runs before the PCI core selects the power state, for
+ * runtime suspend as well as for system suspend.  Keep the port out of D3
+ * only for the former.
+ */
+static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
+{
+	if (!quirk_amd_gfx12_swus_match(pdev))
+		return;
+
+	if (pm_suspend_in_progress())
+		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
+	else
+		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
+}
+DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
+			  quirk_amd_gfx12_swus_suspend);
+
 #ifdef CONFIG_X86_IO_APIC
 static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
 {
-- 
2.53.0

