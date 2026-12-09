Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95AC606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oDc2qaQP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35E7A1126B0;
	Wed,  9 Dec 2026 20:46:09 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48E4B10EC78;
 Wed,  9 Dec 2026 20:45:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ju/m/dPYe4zkVuzcCwowOcaRFrHcvlczuCo4Cvo0fmn07B2PRPFroNu+hPqLCQj7aSeLYV4UWf7jA46V9Kjedl8OVc3U/nvDNDFzVItnw5otYT4sVYzihbbAjobeUMVi8mHKm0K5G4ysmWmg/7094sLyDSUVYZurnmbdUAdzPtp4KPJZOl4TG5idCok0xi5bAhbmHAC3ysHEAZ+4tm2QxdQzQQ9XFpX8Jjr3xEWb9ua74I3/7MD9W1JOvJrPlqLd9BzLjQMZN7lU/yLn0adhgOvCdCOb3MN/LUZSTXXNGxu6Dduth9LaFZE7omg/4HwIOrDcSj5/Z8Q4X+/rdpK1CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U1LnbPAf1lzpZWNfg508ult304Lul2I9K6P7mjlkSeM=;
 b=Jht2WIFFpNSxCqNSVQrj+fcqtSNkl71T+zu6+CPLu1nyMOVc5BYXlOSQqHf+UWEPIWh3RpnsbqiH/w873xBF5NtX0L6dK/n9x8KrAul2e1WDolmmtkso4P5blzMOj1W6WTvyOOdZAzHPF3twq51+4385LBVZ+9LxsbAd7++AkbvdnApTg0Z3qlYx4T0QV4MPYTvP/1r2xqhrDpzasD4LvONPAazjSP2d1Co8WK1Jea0hvU/PNirvT5IcJ6j1Vrsfs5Uu5Fn08Rdjqsg+2JL8Iev6fMQvYxesqlnult7lj1y8kExuJbGnFZ7LvMosQ40F6nlKpYzsVSwSyrD8XYiUjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U1LnbPAf1lzpZWNfg508ult304Lul2I9K6P7mjlkSeM=;
 b=oDc2qaQPMjusS0qq59DxQe2clagFP86pJRss3R3t43N3nnbM+ygEaGvfj7tejqvw5UFIjm70Lh1gC7iyO7B4WWFsz5OFP5G9OUZxfLBDQlBM/Lj+ZbNFCCk9+8gIBAV4tjhdOEQlvL54t/C57EMW3cWq/0Kh5CLEp0twFOB5ezg=
Received: from SJ0PR03CA0363.namprd03.prod.outlook.com (2603:10b6:a03:3a1::8)
 by DM4PR12MB6566.namprd12.prod.outlook.com (2603:10b6:8:8d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 20:45:50 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::6f) by SJ0PR03CA0363.outlook.office365.com
 (2603:10b6:a03:3a1::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 20:45:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:50 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:44 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:19 -0600
Subject: [PATCH v2 4/6] drm/xe: report the GPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-amd-staging-drm-next-v2-4-8d301401c16b@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|DM4PR12MB6566:EE_
X-MS-Office365-Filtering-Correlation-Id: f2fa991d-0b78-4d66-2849-08df563568e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|36860700016|82310400026|376014|1800799024|23010399003|18002099003|22082099003|10067099003|921020|261009223027099003|261021121427099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info: 11AWDKdkxHOtEkbpyisHUhuyeCP/1TMf+t2K31f6ytBf/H2/ZqfZz4OvwPNssjB7x01TUOUeUvdvbPzjz4ULUp/9175rJyipRkwx1gPeclQgEAs78VGV06pz9Y2XmslqqVu5rrUsdlm13W8hvd+vISJl7hdVTsCx/E+wXWfcsxQeAVjAOG4a2jZnWUEQy016JjSQGoJtcaFnzDVQvHh0+n80COV3T784ELf38j2yGpmBgqprHa6e+OPDcgEWD1PD5Pm8geY5fm4ug55wb9GFV8QZHIEdLL42rCvqCoUdiYw7InC6mtEwZ1ILoe/pLryNRfJRXOR3aPzbS/F8CvX17JQoyDv+TMU04VmCU4RDHeQjEiCafxZe7u9UZc5xSErV2wSwJP+Tg8jqJlgrskrTYWgwocuMOoeaVeVupeIogElV/S/SqwsZhMqC262wwzjlDqRV5nn8s9Jkpx/9agCQ7x+D0YDtg8hBTnQ4F4+Q51X5TUjT9grAbqNBvIINsMl9vTxZRhw5z/m7Arqcqy2LHGaVSZhbvG8EjhLnATLf3pzc8GdhmK8iYD+BomPvKi72SRinucsKljg3FEAop0+PReGseH8aM/uUFvM7QFOJLde+I0kQlRt/7o6KTUhWX2EIuId/VtC/dkASDcfMNbukaC9Qj4Ra+5ccNp7S5HxhErhdHnCrKnVQw9tZzZtOhlcZ7xn0hpFM5+jkReWfAA9EoMmOSnnnvElsJduZ4aEI8jvkvIeEENJ1bw/8LNK71YCn
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261021121427099003)(11063799006)(56012099006)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zlQ4LMAWd1YFECixbta2cOYgGgXjY72a6CBNwSUimz9eFNaF0PpOMcULh71Tk+cwmB2l5/nPpX4Nd9r19xGNqKgQ6PZ/hdbH8Bgda0UXnEyER7H7ti7NgsVL7uF/dR5bATETxDf5T/Quw/EIQT9KdRBiy2HMywaZE31wNMQSIPptbkbUozBxfeT/w/9gUOxAMjgYG8BcBX8vjcMtmoGBusOB1CcHG3o64P5hGmAVmojXupXIzOvZfyb40jBfRyfdCJq9DLf+GUI8h4DlvxdihxRc2W7Sy/wtlT1DLp23vmjsKvBcjtzhlJSdExxq0wD2rtRg8qo+6FkQ/QAu0+czpXmnDvYv29TwZ7TAoTrwdOvJ3jWYKVE2s+R7ZC6gIH4njVHwkIProx2Ho4lTZprGKlhj4aTux5JiNJlpj8Xb9I8J+dGsPkfotdD1Urfy8ih+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:50.1875 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2fa991d-0b78-4d66-2849-08df563568e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6566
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

Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
reports whether the device is discrete or integrated.  The type comes
from IS_DGFX().

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/xe/xe_device.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 7e6027f49a4ca..5235eaee5dc91 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1049,6 +1049,8 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
+	xe->drm.gpu_type = IS_DGFX(xe) ? DRM_GPU_DISCRETE : DRM_GPU_INTEGRATED;
+
 	err = drm_dev_register(&xe->drm, 0);
 	if (err)
 		return err;

-- 
2.43.0

