Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9148606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dG7f3tda
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1440D112DFA;
	Thu, 10 Dec 2026 19:36:23 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82748112E07;
 Thu, 10 Dec 2026 19:36:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iksqo1t6+aYjevd6hqLK5geG3Q7tExIl4aTDbIOk6IQJmaI7xXrc2PQtZAep0PhmC/XKv+jmeGhbJIFGOLjxoYxd9iSL0kxr8q1AUn0zTFtUXvF7MLzQ0v66WwF1Q23F578Z9HRdP9jWESy48O7+JFcDCnBw8eswaCm0KBbzNdolUxlTLramAuzluVYea+WzA1kLL8nmHdEvEM9ao7SASXpgOa72XGwWPRWNCuwSArfajvjmpmwl9IklIA98OLbkkmfUnJrtx0uiCw+wfLpSKT6PrRrbpYlnLG2as0aqvn8jS38k9a+VZ8G5GoIi1hqhbqz8+DDyE2PXOKdZWkrPiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9f1kvAndJDBhvs+eCN228XbbJgHGQc4RAwVuK5tm4i0=;
 b=ZOzv5/ST6Q/R/elkZJrNyLwDSLzbdP4GSxI55fkZKdm9rotsR5wcvNEj9XdYcg4dgqxSQQddpgn0TkTtlVNVVYhueZ6MiugIEnVy8+aqCitXluwDGI//sgs+vwd5PzXfnjCI/pDbvdlWd/zob8gzyWmyOuES02G7PXC+sKEOd0+u2Ir3prEEYK5VCoQHOx/Uwppcndi6LeDXFeaeBub9JSwIzSDy6EVxmp7z1uT9tztsPvzSaV6WuwrwAGnctol3fYkTtC4krZwvfySUmpByvZHapmJs/WP5WLq5FTJH2KBBrnCCDlFKyaLGOIw+AcpL+zihkMj58ldnWbEtCZyKzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9f1kvAndJDBhvs+eCN228XbbJgHGQc4RAwVuK5tm4i0=;
 b=dG7f3tdadjnzNOlc0AuO5byy4aSV26HjBSFUvpqximaDjf+OsHo1pB9ldYvD2xAE6f63kXBZhQZgp2NmpgZFwNiCaT+g29gejFOBqBJ+JCLdCwd2VNNY/Go5G2Q0mWqE8+kisc79JnY0bpiD/Er69z9c0lu9vMlae+ccnVaQ3gM=
Received: from CH8P221CA0031.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::39)
 by LVUPR12MB999161.namprd12.prod.outlook.com (2603:10b6:408:3a2::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:36:02 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:610:25c:cafe::19) by CH8P221CA0031.outlook.office365.com
 (2603:10b6:610:25c::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:36:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:36:02 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:36:01 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:48 -0600
Subject: [PATCH v3 7/7] accel/amdxdna: report the device type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-amd-staging-drm-next-v3-7-455f9141ea0b@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Min Ma <mamin506@gmail.com>, Lizhi Hou
 <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
 <mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|LVUPR12MB999161:EE_
X-MS-Office365-Filtering-Correlation-Id: ef216a08-4249-41eb-5e60-08df56f4d308
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|6133799003|22082099003|18002099003|921020|261026121527099003|56012099006|10067099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: ChQZXDe3Xp9HpvAjmZLcH5D91thGk9fAQfJQiIbjWjrzLyiJMzm8qsJHreiSeXZqSddW9urLnQhfJGXNtM5yg5bcKr3KRHvAXNEKTYVsymbrlhz2WOsyw2bWNr4AyeYg1jc9BrF9nRE2eEeIgQ4xZm79dMsL9ruM5O3lTjfXGK+9lOru17R1TI23uEqnWMWJL/o5AVcbQbD6YJGEpxUO3jBLrqdUDr+wFl7DmEIEaY+6IO0w/jXSqcblTM4RBxcJB/gXn/2Y8u/Ag7TWX9kMQrlOWUKekTOG3/Tf1ZgP+ANlThyvi8/s06Ki8OKP3jzTaa5tk+WwBAIQ23nDS31rO/2QizR2F7fY20K4u/2i1zxIL8Gzp3m4Xx+y2k7UuGi9yvq49+L2wGn2BlvDi4NnM910DnUfd1w6ja6mIhwhjjT/iZVfch1SmS7Q/c0JxeMtVzfAlbVKdiImPMAtDHEWvFfPZsB81HtefhVoXOElmx2M6W+Qjfk5MkbWiIzw5QYkudiNDwQUwASHqwaJ12J9D2JSnFNRS+MYSDdBInCyZDpGf/6GKcLgISKMKtWmUQN4uuHdbqMYAxc0UuPQETSWOuEbZYfg+z3JER5MABoI+dMdo+ofHSgQhPU6eegrfiJ87tr0pmksiXSMl5cPjRcmauo1LlQNRM1fLzCZWwi68pwSwadhpKegJA0N2fiqNxs+DOuByYGOpE+tdY2RhYyaM8ITnr2QAGrHAuEf9G8Z6fpH6JWpuw6Cj5Tjs1oXf2n4
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(6133799003)(22082099003)(18002099003)(921020)(261026121527099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3CuMEaj59ONpLxdFlGksnS9C8xxdAWvymag9QDP4fZ4XbWfk0SQeC3dJ1qrAUGLhOSgqHtdkHf/jkU8cJpjUP9RHXTibtVX++JwzilM6/meijtKtzLtvc7YcZ3eJyJVuM4+ynXUPWLC/yFNhoPgXtgh+WNO0a1w8UqYNLnM/dENgi5kLPzFhEaWJHG7TCr0yoM/9y9sJ3q99Dx39o2WUiMCFPds+ukxKJbR8DMoi4Zer+x1C7GTGArbt88FgOHuDAb3VzzOVIIgmauXLqgry/rXIXP7abmGLuOrvLnx/QDDwKFcALfdxTVSBIgfUcd5ffKB6XoViXYo3i1DC27biasbGqF/QflRr6sEWkK2jpCrGYDsmPejONZTKHMwKCZt5jf98ew69t9+OvE3X0hJp81Yzcffsyy0oYzVflnlh62fsoWjQ5fDs/JaMuKDDsTGj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:36:02.2006 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef216a08-4249-41eb-5e60-08df56f4d308
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999161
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

The NPU is integrated into an AMD client APU, as described in
Documentation/accel/amdxdna/amdnpu.rst.  Report it as integrated through
the generic dev_type sysfs attribute, which is also exposed on accel
nodes, using drm_dev_set_dev_type().

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

---
v3: new patch.
---
 drivers/accel/amdxdna/amdxdna_pci_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/amdxdna/amdxdna_pci_drv.c b/drivers/accel/amdxdna/amdxdna_pci_drv.c
index e4688d7c77e10..b652645de651f 100644
--- a/drivers/accel/amdxdna/amdxdna_pci_drv.c
+++ b/drivers/accel/amdxdna/amdxdna_pci_drv.c
@@ -459,6 +459,8 @@ static int amdxdna_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto failed_dev_fini;
 	}
 
+	drm_dev_set_dev_type(ddev, DRM_DEV_TYPE_INTEGRATED);
+
 	ret = drm_dev_register(ddev, 0);
 	if (ret) {
 		XDNA_ERR(xdna, "DRM register failed, ret %d", ret);

-- 
2.43.0

