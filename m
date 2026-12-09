Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B0B606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yojh7qm/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B71B11257F;
	Wed,  9 Dec 2026 19:08:35 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011065.outbound.protection.outlook.com [40.107.208.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D29F9112581
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A+07oLFI4ruLgUio+aBE4B5pJAyrNEDrH7glup3NksNJyHNwl1EjPcKzX0HkxKzsZgp4i9gCxSvKfQsC5sR/a8eRouzErZlZpqCDhwpo8ETlIDceyFtzqGNpnHEwFR+25qSKTOFKURkPhDv1k/jyLfnaoWBfoyoDNrOO6pfbXbtSXPwjQ1cqlBEzORjHv1m2syKUNxw2wxf8G6Td/Jf/B4JuDos+/lv3wJuC2kxddpSJFIzZ8djHtJUYz+fivE80eobuLPcQiVk5dM2UJp9ukYwNGxXm3brQ4yAVo/7OS1vEwOCZ7zS1fTME/NmoqKIFstoFqSCGjCM6kJzh/VV/gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g46+Mn9L3QPBXBAwBR5wYS9yj52gNRx06v7nCgPSP4Y=;
 b=yot3tehoX+dVBLqwgABvb/3PCNMHOiCTU4WlSeFAYGGc5rVlCqWuwUb6Jp4EYGgwXjmhJz2CeFm5Bi5HPgq2BqLUt9Y9rDELhM+w3g+Xg/EP4aulbVzoxstGD4HoGBCE+4xwP/DnkBwjT7BRXsbF1TZ7F3t2W+XX3u2naNkr9rryvL3DXPuNmvR6OiPLJwUYymfiePdg3rBlPhR0rpLSpGTGh+Kh+4OlNi33nSvc4vrszLOuGwJRYsRX09mBUXhjqYpInp7hc2OOjU86MrcA2ZLjegQHcHjZesZB2b561btg/ZPnwxo5bPN2A6ANUqBz9wk3tofD8ZnXDyU/zo8/ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g46+Mn9L3QPBXBAwBR5wYS9yj52gNRx06v7nCgPSP4Y=;
 b=Yojh7qm/25j3XfZRO3k2Utw+50hK/FUr1TIY5+mZ8yTlDRyo9TuFAOzPXhld6upI1bmqTz4bCKSimM3cERILsieICktkmFzO6m6imsfHf0SvK3BJbNBPU3Z5EpwKXyuNbqQSRIvJoq3W4ahc/Pe6YmbKJ31ZgP8bCikTAfoXyVw=
Received: from MW4PR04CA0312.namprd04.prod.outlook.com (2603:10b6:303:82::17)
 by BL3PR12MB6619.namprd12.prod.outlook.com (2603:10b6:208:38e::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:08:22 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::a2) by MW4PR04CA0312.outlook.office365.com
 (2603:10b6:303:82::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:08:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:21 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:14 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:08 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 06/52] drm/amd/display: Test the bound before dereferencing in
 debugfs parser
Date: Wed, 9 Dec 2026 14:03:54 -0500
Message-ID: <20261209190716.1867917-7-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|BL3PR12MB6619:EE_
X-MS-Office365-Filtering-Correlation-Id: dc2f461d-144f-4afd-f36a-08df5627cac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|18002099003|22082099003|3023799007|261022105027099003|261102123227099003|56012099006|261021123027099003|261026140227099003|261021121427099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zQuNpkVU6iWdbUWhk4bCel1z7Q2WtcUqeckXgWCly5vQxyE3PIwQnlDNFHbKQgK+1q1Q3mE+c/BmCt+n96PRbMi+jT9lv2mUXPPISez5wFZV81M+2zudY8RSgS0Oq3VXwHoHwha6tcLAMGhvBusFGuo0n/SSchBeUewA7mJW24oEMnxFfP/ukcLoLd2Za8YZHX+iltjMxg8olY6HpNw7V2cAuWGFR52RfTGqUU5z6hjIPjeuAMUx0oqKSlt+e9krlgGkMhFdLGA+O2QX5guk6unR0xzSis1kXcilx5q5PKkUOQr+GoSUfHwPVbH4RO7wpz26LziK96nUjsuG6cNnJydAwsXijtdqXI0GLlOiLL9GA3ChOaLAoHhC5/h/LAsybWyDuvAs95Q6zPqUR5/2maUTvMVnjOeeExc69Z8zbwz/8dMA/DTuxeo5DqDragZoqHUvQLpxGDSqy6cc3w0xu4cbosH9C8I72Qh9drWXxoqtr2zhIWivgSFjed9pWKzzel4t00tse7UC53knzhdJdtFUwKLkOtYT3CcI2wPhWZx8y3xKK+V/BraboKYJKNuQ/LNyBYT8oi8ZqTOOuqlolYSn9dJg1/n06LZKxmwk4m8ndo4OvtDCW1v/CFztkFo7O5/+OmVexTMQqPnWtMBLhtFPKyPYWDz+e//FZzZ9Md8Y2wseM00m1H7vpd8j0nugBS9WnEes+/u3rV0QkmEXmg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(3023799007)(261022105027099003)(261102123227099003)(56012099006)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: k/KWKggkWXq+MJna1vzZEVVEcg4rUyYJsRWNwZkqAiP45hpdh1swWDhF8vD/JXE+ANnJ10nhBsxFVPmpSxX/EnsnQoXCvKWVIb87BmOjbGKLFmq60c3By2nYoh/VgQ7uluVTG085xdBIJtbUrPScGO38jSf0oySdEBEED6AVo+/IasygoedHprvY2Ui2IHrEy0tqaqCuTazJB3qUkOhSMcanql2WMwNa5gq1dtY0VDGPkziCWE5LadFyQQurjbNqJ5f9XkaCP82kjKss3LcfIPO3G8peMVNJCMGbL/80BE8sneSiREeirjRSFL3zjYQCvW7lsYR3ScE8HbIb62gjMdkk6QL8lMYSnmD2dgvY5Pb6NSR9SY72plp8/rVLEms51PSGuEwc+qWhZ+W6LRJHV1b3n9AhMkLdg3vZvs3wyLEqCAJrt5zT6DdmA/yhcvmd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:21.4219 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc2f461d-144f-4afd-f36a-08df5627cac0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6619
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
parse_write_buffer_into_params() has four loops whose conditions
dereference wr_buf_ptr before testing wr_buf_count against
wr_buf_size. Once the count reaches wr_buf_size, the next test reads
one byte past the allocation. Writing exactly wr_buf_size spaces to a
debugfs attribute that uses this helper gives a KASAN
slab-out-of-bounds report.

[how]
Test the bound first in all four loop conditions. Only the order of
evaluation changes.

Found by CodeQL (CERT-C INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 187adcf3d056..7f791288ea76 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -98,9 +98,9 @@ static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
 	}
 
 	/* check number of parameters. isspace could not differ space and\n */
-	while ((*wr_buf_ptr != 0xa) && (wr_buf_count < wr_buf_size)) {
+	while ((wr_buf_count < wr_buf_size) && (*wr_buf_ptr != 0xa)) {
 		/* skip space*/
-		while (isspace(*wr_buf_ptr) && (wr_buf_count < wr_buf_size)) {
+		while ((wr_buf_count < wr_buf_size) && isspace(*wr_buf_ptr)) {
 			wr_buf_ptr++;
 			wr_buf_count++;
 			}
@@ -109,7 +109,7 @@ static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
 			break;
 
 		/* skip non-space*/
-		while ((!isspace(*wr_buf_ptr)) && (wr_buf_count < wr_buf_size)) {
+		while ((wr_buf_count < wr_buf_size) && (!isspace(*wr_buf_ptr))) {
 			wr_buf_ptr++;
 			wr_buf_count++;
 		}
@@ -126,7 +126,7 @@ static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
 	wr_buf_ptr = wr_buf; /* reset buf pointer */
 	wr_buf_count = 0; /* number of char already checked */
 
-	while (isspace(*wr_buf_ptr) && (wr_buf_count < wr_buf_size)) {
+	while ((wr_buf_count < wr_buf_size) && isspace(*wr_buf_ptr)) {
 		wr_buf_ptr++;
 		wr_buf_count++;
 	}
-- 
2.43.0

