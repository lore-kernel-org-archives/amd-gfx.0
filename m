Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6902606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 10:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pXdgss34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B0D51126B4;
	Wed, 16 Dec 2026 10:08:16 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012022.outbound.protection.outlook.com [52.101.53.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AC3E10E8FD
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 10:08:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rEv829+BwV8aQwLfGMaLiFEMlrjpG+2HHjj6DMeswRSYcuMSzihGjIghEljLx6i6wV2BsM9WJFVs7vftXOvi1Y7Zl1aw688rkvfAi9F6CwPSHxKDrHmPdvIZs+UJ7rRqXPmpaoZJzvp/1UDpHaFL8FwSlT2nb3k3CnuyeMlOmhCb6y4WW0ZA1emcaQzwLxcRbM537ZBLzlc9jV6VzdqLWzpJPlysTk0HxmR9pTUzcJBI7YRsW4F2dE/lA8Dgk9m3S0VKXnBWvssyQ1N5rbMCk2e3E/gArRa59n80tVD4rzCQ3hQJZFAwNuVWEdXAoudIz0VVOOOOQCTUU6WhFH5UIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UsviBN5S7fTqZrQXmb8amJldR1uFgRCdt1AjGz1dAd4=;
 b=sRR3mAbfwZg+oExZcpbP3nzbldaz+5GW/5rF9NppYLBa6OE6h6mekjON3xypv7EPCLCY72QZFVzclh5jLBDwu3kSrRj4RdXsDuO4Bpi2T9A7gjZEctr+9FQre0PyBFq0RDN3Lqq1eUi+rwdRKojZT87/Wa9wmfdGl8nTC9OSVlnleGG1XIbf6UnJ1TlNRHYjcpYWnEE8tvPBwPeUpQNKQ4YMUVohCKuhcf5usEsH+PXpmGCLSp7xI837B6dpRAv/6Ju93qVRIp1VqOjlmuo2iWdSLyqMLy6SfPJilGgThPT4KGSxVkLGgwSTnJ6TXEepRI4PKOwOjYUuhFKef3htbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UsviBN5S7fTqZrQXmb8amJldR1uFgRCdt1AjGz1dAd4=;
 b=pXdgss34JidWH1eHR+bFjSnoAgRNeY8HWQZvcEEBxdH/9rqnz5NfeA0Ecfvj9YyeVAKgpLZ8VvctJ2qNSFxNJWOpjXrwvfgIGc6GJ9QETWgzK9McYDJJO6LPd98mCB396qVTKLpH1IBC6RPGJs97VUBKX1qN6fggDUStjegL9GA=
Received: from BN9PR03CA0983.namprd03.prod.outlook.com (2603:10b6:408:109::28)
 by IA1PR12MB8406.namprd12.prod.outlook.com (2603:10b6:208:3da::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:07:58 +0000
Received: from BN2PEPF0000A98F.namprd04.prod.outlook.com
 (2603:10b6:408:109:cafe::ac) by BN9PR03CA0983.outlook.office365.com
 (2603:10b6:408:109::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 10:07:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN2PEPF0000A98F.mail.protection.outlook.com (10.167.248.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 10:07:58 +0000
Received: from mlse-blrlinux-ll.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:07:56 -0600
From: Lijo Lazar <lijo.lazar@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Alexander.Deucher@amd.com>,
 <Asad.Kamal@amd.com>, <kevinyang.wang@amd.com>
Subject: [PATCH 2/2] drm/amd/pm: Keep pm attribute update helpers together
Date: Wed, 16 Dec 2026 15:37:05 +0530
Message-ID: <20261216100705.1630992-2-lijo.lazar@amd.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216100705.1630992-1-lijo.lazar@amd.com>
References: <20261216100705.1630992-1-lijo.lazar@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98F:EE_|IA1PR12MB8406:EE_
X-MS-Office365-Filtering-Correlation-Id: 60fc4c67-8bc9-4924-87af-08df5b5c7624
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|36860700016|82310400026|22082099003|18002099003|261028144727099003|10067099003|261022105027099003|261009223327099003|261009221227099003|261009221727099003|261021123027099003|261009220027099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 9C0cP3itU4+P6vUmaiPn0ussnu+MGO9ZHjwOZl21FvNATMGyeWuX5DjNNbwbpwC486zW8JHqXpmiZwlkif7wRwHjUuVf8bf9lkcZiTPGlTvYqX0qyjN9L8AM2WK3cHlJU4qRtXWAoQ5+zVj3IFVdC0G6r2CNcqUZ8J7VYmmmUCllJs+iUx8o5QticQQinv5KRzyyjKDmAYwUP1TOdpK9RLzgCrdpAig8lFTHM463hFvBv/G4vwBCsiCsNMtmrc8Zb+1aTpjr3+2PcoedUWOiw8vW0nz6rSZWQT+DaSNbNQIOPDnKkdQjFvnu0dIlZDKlzBRJKIOQ8dyNqkK8Q1Vg2kLU4c2iYL1s2qIRnP0g+BG2sDdaLmOyslvo9ZCBRJ6qRlPxmDpfk72XDhg7KO4K7VjNJEw/wWS3FSVINMGYH8BiwxQYnSGGsiK0Dv1Bnl6eTlbgLlpjiFgD1ab1QigpJ8EvT1J6LEvkwC7OdL8DIaWKgfhQKaHZToFsLC1Xo7mT2Q0b6vmQFp09iOqBg8OuVtJK+Yz3aBZsrYdqaIt+cIapWwuOMv1e010w97OetifjlhVRvPW8mEO8y2r4pOwNkQpHuKnnrqmDnpaE3cFU7W3wAiqzAmtNKDxbidvNLUmeDXmfqWA2rriu5oXruncppc66fEd9kDG8qKGXbz+rhgpzd7dsJrzzUQKXOpGGzyuoKd1HgjXf8QgihLxccyus1A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261021123027099003)(261009220027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WDyR3l63WV7RRQOxG2+0po7OYvHvoAA0x3Avi524jyhh12wnbc4SnTspk6TV8PdNF/Puc6I2Lgm8p69Smen4tV1uOWaQoaUPT/j0FEMVQcDu5p77J0lYTV0Hhm9CuhJUN3mrpheOkgTpdH9p/j3h8I+eJRjhGAJQqLrlAxHHh9WdZu7urH6kvkxXOwyRg8bqbdvwQfgKav7Juf4p3dOli5qj1lp75bp5SL83XHptmYq0pznnNSSEnH6ihs/IHXyvDtrskjAJ3aLi0hfjKpV12D5i3M9/wJFD/TR/cKq1huXNRvCXzYh5M7UyUdXO8m5uDBGTPs7fw2ZT8vZdwrGmsTAde295GQK1MKulmlNYLoucJqHtJVeA96UjMz44ZgbpkvbqsxXs37Vmeyvw93iBpTXdbBr8leBC6dL0f1le0ZPhcCsz1ccLDYc0sdRCBsen
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:07:58.6715 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60fc4c67-8bc9-4924-87af-08df5b5c7624
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A98F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8406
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the attr_update helpers below the pm attribute definitions so
that all of them are in one place, and add prototypes for the ones
referenced by the attribute definitions.

No functional change.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 418 +++++++++++++++--------------
 1 file changed, 219 insertions(+), 199 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 54b3edbccfb2..8ecfdafdd107 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -1732,17 +1732,6 @@ static ssize_t amdgpu_set_apu_thermal_cap(struct device *dev,
 	return count;
 }
 
-static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
-					 const struct amdgpu_device_attr *attr,
-					 uint32_t mask, umode_t *mode,
-					 enum amdgpu_device_attr_states *states)
-{
-	if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) == -EOPNOTSUPP)
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
 static ssize_t amdgpu_get_pm_metrics(struct device *dev,
 				     struct device_attribute *attr, char *buf)
 {
@@ -1913,93 +1902,27 @@ static ssize_t amdgpu_set_smartshift_bias(struct device *dev,
 static int ss_power_attr_update(struct amdgpu_device *adev,
 				const struct amdgpu_device_attr *attr,
 				uint32_t mask, umode_t *mode,
-				enum amdgpu_device_attr_states *states)
-{
-	if (!amdgpu_device_supports_smart_shift(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
+				enum amdgpu_device_attr_states *states);
 static int ss_bias_attr_update(struct amdgpu_device *adev,
 			       const struct amdgpu_device_attr *attr,
 			       uint32_t mask, umode_t *mode,
-			       enum amdgpu_device_attr_states *states)
-{
-	uint32_t ss_power;
-
-	if (!amdgpu_device_supports_smart_shift(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_APU_SHARE,
-					      (void *)&ss_power))
-		*states = ATTR_STATE_UNSUPPORTED;
-	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_DGPU_SHARE,
-					      (void *)&ss_power))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
+			       enum amdgpu_device_attr_states *states);
 static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
 					 const struct amdgpu_device_attr *attr,
 					 uint32_t mask, umode_t *mode,
-					 enum amdgpu_device_attr_states *states)
-{
-	*states = ATTR_STATE_SUPPORTED;
-
-	if (!amdgpu_dpm_is_overdrive_supported(adev)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	/* Enable pp_od_clk_voltage node for gc 9.4.3, 9.4.4, 9.5.0, 12.1.0 SRIOV/BM support */
-	if (amdgpu_is_multi_aid(adev)) {
-		if (amdgpu_sriov_multi_vf_mode(adev))
-			*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	if (!(attr->flags & mask))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	return 0;
-}
-
+					 enum amdgpu_device_attr_states *states);
 static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
 				      const struct amdgpu_device_attr *attr,
 				      uint32_t mask, umode_t *mode,
-				      enum amdgpu_device_attr_states *states)
-{
-	uint32_t gc_ver;
-
-	*states = ATTR_STATE_SUPPORTED;
-
-	if (!(attr->flags & mask)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
-	/* dcefclk node is not available on gfx 11.0.3 sriov */
-	if ((gc_ver == IP_VERSION(11, 0, 3) && amdgpu_sriov_is_pp_one_vf(adev)) ||
-	    gc_ver < IP_VERSION(9, 0, 0) ||
-	    !amdgpu_device_has_display_hardware(adev))
-		*states = ATTR_STATE_UNSUPPORTED;
-
-	/* SMU MP1 does not support dcefclk level setting,
-	 * setting should not be allowed from VF if not in one VF mode.
-	 */
-	if (gc_ver >= IP_VERSION(10, 0, 0) ||
-	    (amdgpu_sriov_multi_vf_mode(adev)))
-		*mode &= ~0222;
-
-	return 0;
-}
-
+				      enum amdgpu_device_attr_states *states);
 static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
 					  const struct amdgpu_device_attr *attr,
 					  uint32_t mask, umode_t *mode,
 					  enum amdgpu_device_attr_states *states);
+static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
+					 const struct amdgpu_device_attr *attr,
+					 uint32_t mask, umode_t *mode,
+					 enum amdgpu_device_attr_states *states);
 
 AMDGPU_DEVICE_ATTR_RW(power_dpm_state,				ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
 AMDGPU_DEVICE_ATTR_RW(power_dpm_force_performance_level,	ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF);
@@ -2087,6 +2010,92 @@ static const struct attribute *const amdgpu_pm_attrs[] = {
 	NULL
 };
 
+static int ss_power_attr_update(struct amdgpu_device *adev,
+				const struct amdgpu_device_attr *attr,
+				uint32_t mask, umode_t *mode,
+				enum amdgpu_device_attr_states *states)
+{
+	if (!amdgpu_device_supports_smart_shift(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	return 0;
+}
+
+static int ss_bias_attr_update(struct amdgpu_device *adev,
+			       const struct amdgpu_device_attr *attr,
+			       uint32_t mask, umode_t *mode,
+			       enum amdgpu_device_attr_states *states)
+{
+	uint32_t ss_power;
+
+	if (!amdgpu_device_supports_smart_shift(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_APU_SHARE,
+					      (void *)&ss_power))
+		*states = ATTR_STATE_UNSUPPORTED;
+	else if (amdgpu_pm_get_sensor_generic(adev, AMDGPU_PP_SENSOR_SS_DGPU_SHARE,
+					      (void *)&ss_power))
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	return 0;
+}
+
+static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
+					 const struct amdgpu_device_attr *attr,
+					 uint32_t mask, umode_t *mode,
+					 enum amdgpu_device_attr_states *states)
+{
+	*states = ATTR_STATE_SUPPORTED;
+
+	if (!amdgpu_dpm_is_overdrive_supported(adev)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return 0;
+	}
+
+	/* Enable pp_od_clk_voltage node for gc 9.4.3, 9.4.4, 9.5.0, 12.1.0 SRIOV/BM support */
+	if (amdgpu_is_multi_aid(adev)) {
+		if (amdgpu_sriov_multi_vf_mode(adev))
+			*states = ATTR_STATE_UNSUPPORTED;
+		return 0;
+	}
+
+	if (!(attr->flags & mask))
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	return 0;
+}
+
+static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
+				      const struct amdgpu_device_attr *attr,
+				      uint32_t mask, umode_t *mode,
+				      enum amdgpu_device_attr_states *states)
+{
+	uint32_t gc_ver;
+
+	*states = ATTR_STATE_SUPPORTED;
+
+	if (!(attr->flags & mask)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return 0;
+	}
+
+	gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
+	/* dcefclk node is not available on gfx 11.0.3 sriov */
+	if ((gc_ver == IP_VERSION(11, 0, 3) && amdgpu_sriov_is_pp_one_vf(adev)) ||
+	    gc_ver < IP_VERSION(9, 0, 0) ||
+	    !amdgpu_device_has_display_hardware(adev))
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	/* SMU MP1 does not support dcefclk level setting,
+	 * setting should not be allowed from VF if not in one VF mode.
+	 */
+	if (gc_ver >= IP_VERSION(10, 0, 0) ||
+	    (amdgpu_sriov_multi_vf_mode(adev)))
+		*mode &= ~0222;
+
+	return 0;
+}
+
 static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
 					  const struct amdgpu_device_attr *attr,
 					  uint32_t mask, umode_t *mode,
@@ -2190,6 +2199,131 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
+					 const struct amdgpu_device_attr *attr,
+					 uint32_t mask, umode_t *mode,
+					 enum amdgpu_device_attr_states *states)
+{
+	if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) == -EOPNOTSUPP)
+		*states = ATTR_STATE_UNSUPPORTED;
+
+	return 0;
+}
+
+static int default_attr_update(struct amdgpu_device *adev,
+			       const struct amdgpu_device_attr *attr,
+			       uint32_t mask, umode_t *mode,
+			       enum amdgpu_device_attr_states *states)
+{
+	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
+
+	if (!(attr->flags & mask)) {
+		*states = ATTR_STATE_UNSUPPORTED;
+		return 0;
+	}
+
+	if (DEVICE_ATTR_IS(mem_busy_percent)) {
+		if ((adev->flags & AMD_IS_APU &&
+		     gc_ver != IP_VERSION(9, 4, 3)) ||
+		    gc_ver == IP_VERSION(9, 0, 1))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(vcn_busy_percent)) {
+		if (!(gc_ver == IP_VERSION(9, 3, 0) ||
+		      gc_ver == IP_VERSION(10, 3, 1) ||
+		      gc_ver == IP_VERSION(10, 3, 3) ||
+		      gc_ver == IP_VERSION(10, 3, 6) ||
+		      gc_ver == IP_VERSION(10, 3, 7) ||
+		      gc_ver == IP_VERSION(11, 0, 0) ||
+		      gc_ver == IP_VERSION(11, 0, 1) ||
+		      gc_ver == IP_VERSION(11, 0, 2) ||
+		      gc_ver == IP_VERSION(11, 0, 3) ||
+		      gc_ver == IP_VERSION(11, 0, 4) ||
+		      gc_ver == IP_VERSION(11, 5, 0) ||
+		      gc_ver == IP_VERSION(11, 5, 1) ||
+		      gc_ver == IP_VERSION(11, 5, 2) ||
+		      gc_ver == IP_VERSION(11, 5, 3) ||
+		      gc_ver == IP_VERSION(12, 0, 0) ||
+		      gc_ver == IP_VERSION(12, 0, 1)))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pcie_bw)) {
+		/* PCIe Perf counters won't work on APU nodes */
+		if (adev->flags & AMD_IS_APU ||
+		    !adev->asic_funcs->get_pcie_usage)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(unique_id)) {
+		switch (gc_ver) {
+		case IP_VERSION(9, 0, 1):
+		case IP_VERSION(9, 4, 0):
+		case IP_VERSION(9, 4, 1):
+		case IP_VERSION(9, 4, 2):
+		case IP_VERSION(9, 4, 3):
+		case IP_VERSION(9, 4, 4):
+		case IP_VERSION(9, 5, 0):
+		case IP_VERSION(10, 3, 0):
+		case IP_VERSION(11, 0, 0):
+		case IP_VERSION(11, 0, 1):
+		case IP_VERSION(11, 0, 2):
+		case IP_VERSION(11, 0, 3):
+		case IP_VERSION(12, 0, 0):
+		case IP_VERSION(12, 0, 1):
+		case IP_VERSION(12, 1, 0):
+			*states = ATTR_STATE_SUPPORTED;
+			break;
+		default:
+			*states = ATTR_STATE_UNSUPPORTED;
+		}
+	} else if (DEVICE_ATTR_IS(pp_features)) {
+		if ((adev->flags & AMD_IS_APU &&
+		     gc_ver != IP_VERSION(9, 4, 3)) ||
+		    gc_ver < IP_VERSION(9, 0, 0))
+			*states = ATTR_STATE_UNSUPPORTED;
+
+		if (adev->scpm_enabled)
+			*mode &= ~0222;
+	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
+		if (gc_ver < IP_VERSION(9, 1, 0))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_power_profile_mode)) {
+		if (amdgpu_dpm_get_power_profile_mode(adev, NULL) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+		else if ((gc_ver == IP_VERSION(10, 3, 0) ||
+			  gc_ver == IP_VERSION(11, 0, 3)) && amdgpu_sriov_vf(adev))
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_mclk_od)) {
+		if (amdgpu_dpm_get_mclk_od(adev) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_sclk_od)) {
+		if (amdgpu_dpm_get_sclk_od(adev) == -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(apu_thermal_cap)) {
+		u32 limit;
+
+		if (amdgpu_dpm_get_apu_thermal_limit(adev, &limit) ==
+		    -EOPNOTSUPP)
+			*states = ATTR_STATE_UNSUPPORTED;
+	} else if (DEVICE_ATTR_IS(pp_table)) {
+		int ret;
+
+		ret = amdgpu_dpm_get_pp_table(adev, NULL, 0);
+		if (ret <= 0)
+			*states = ATTR_STATE_UNSUPPORTED;
+		else
+			*states = ATTR_STATE_SUPPORTED;
+	}
+
+	switch (gc_ver) {
+	case IP_VERSION(10, 3, 0):
+		if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
+		    amdgpu_sriov_vf(adev))
+			*mode &= ~0222;
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 /**
  * DOC: board
  *
@@ -2693,120 +2827,6 @@ const struct attribute_group amdgpu_pm_policy_attr_group = {
 	.is_visible = amdgpu_pm_policy_attr_visible,
 };
 
-static int default_attr_update(struct amdgpu_device *adev,
-			       const struct amdgpu_device_attr *attr,
-			       uint32_t mask, umode_t *mode,
-			       enum amdgpu_device_attr_states *states)
-{
-	uint32_t gc_ver = amdgpu_ip_version(adev, GC_HWIP, 0);
-
-	if (!(attr->flags & mask)) {
-		*states = ATTR_STATE_UNSUPPORTED;
-		return 0;
-	}
-
-	if (DEVICE_ATTR_IS(mem_busy_percent)) {
-		if ((adev->flags & AMD_IS_APU &&
-		     gc_ver != IP_VERSION(9, 4, 3)) ||
-		    gc_ver == IP_VERSION(9, 0, 1))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(vcn_busy_percent)) {
-		if (!(gc_ver == IP_VERSION(9, 3, 0) ||
-		      gc_ver == IP_VERSION(10, 3, 1) ||
-		      gc_ver == IP_VERSION(10, 3, 3) ||
-		      gc_ver == IP_VERSION(10, 3, 6) ||
-		      gc_ver == IP_VERSION(10, 3, 7) ||
-		      gc_ver == IP_VERSION(11, 0, 0) ||
-		      gc_ver == IP_VERSION(11, 0, 1) ||
-		      gc_ver == IP_VERSION(11, 0, 2) ||
-		      gc_ver == IP_VERSION(11, 0, 3) ||
-		      gc_ver == IP_VERSION(11, 0, 4) ||
-		      gc_ver == IP_VERSION(11, 5, 0) ||
-		      gc_ver == IP_VERSION(11, 5, 1) ||
-		      gc_ver == IP_VERSION(11, 5, 2) ||
-		      gc_ver == IP_VERSION(11, 5, 3) ||
-		      gc_ver == IP_VERSION(12, 0, 0) ||
-		      gc_ver == IP_VERSION(12, 0, 1)))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pcie_bw)) {
-		/* PCIe Perf counters won't work on APU nodes */
-		if (adev->flags & AMD_IS_APU ||
-		    !adev->asic_funcs->get_pcie_usage)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(unique_id)) {
-		switch (gc_ver) {
-		case IP_VERSION(9, 0, 1):
-		case IP_VERSION(9, 4, 0):
-		case IP_VERSION(9, 4, 1):
-		case IP_VERSION(9, 4, 2):
-		case IP_VERSION(9, 4, 3):
-		case IP_VERSION(9, 4, 4):
-		case IP_VERSION(9, 5, 0):
-		case IP_VERSION(10, 3, 0):
-		case IP_VERSION(11, 0, 0):
-		case IP_VERSION(11, 0, 1):
-		case IP_VERSION(11, 0, 2):
-		case IP_VERSION(11, 0, 3):
-		case IP_VERSION(12, 0, 0):
-		case IP_VERSION(12, 0, 1):
-		case IP_VERSION(12, 1, 0):
-			*states = ATTR_STATE_SUPPORTED;
-			break;
-		default:
-			*states = ATTR_STATE_UNSUPPORTED;
-		}
-	} else if (DEVICE_ATTR_IS(pp_features)) {
-		if ((adev->flags & AMD_IS_APU &&
-		     gc_ver != IP_VERSION(9, 4, 3)) ||
-		    gc_ver < IP_VERSION(9, 0, 0))
-			*states = ATTR_STATE_UNSUPPORTED;
-
-		if (adev->scpm_enabled)
-			*mode &= ~0222;
-	} else if (DEVICE_ATTR_IS(gpu_metrics)) {
-		if (gc_ver < IP_VERSION(9, 1, 0))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_power_profile_mode)) {
-		if (amdgpu_dpm_get_power_profile_mode(adev, NULL) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-		else if ((gc_ver == IP_VERSION(10, 3, 0) ||
-			  gc_ver == IP_VERSION(11, 0, 3)) && amdgpu_sriov_vf(adev))
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_mclk_od)) {
-		if (amdgpu_dpm_get_mclk_od(adev) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_sclk_od)) {
-		if (amdgpu_dpm_get_sclk_od(adev) == -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(apu_thermal_cap)) {
-		u32 limit;
-
-		if (amdgpu_dpm_get_apu_thermal_limit(adev, &limit) ==
-		    -EOPNOTSUPP)
-			*states = ATTR_STATE_UNSUPPORTED;
-	} else if (DEVICE_ATTR_IS(pp_table)) {
-		int ret;
-
-		ret = amdgpu_dpm_get_pp_table(adev, NULL, 0);
-		if (ret <= 0)
-			*states = ATTR_STATE_UNSUPPORTED;
-		else
-			*states = ATTR_STATE_SUPPORTED;
-	}
-
-	switch (gc_ver) {
-	case IP_VERSION(10, 3, 0):
-		if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
-		    amdgpu_sriov_vf(adev))
-			*mode &= ~0222;
-		break;
-	default:
-		break;
-	}
-
-	return 0;
-}
-
 static uint32_t amdgpu_pm_attr_mask(struct amdgpu_device *adev)
 {
 	switch (amdgpu_virt_get_sriov_vf_mode(adev)) {
-- 
2.49.0

