Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A82606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AjvglHrV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60E10112E9D;
	Fri,  4 Dec 2026 10:54:26 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011036.outbound.protection.outlook.com
 [40.93.194.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBDDD112EA9
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XKNLGeGzvI9GbH2OLTYhjpUhCHRI/e9VzimmnXbxFoI652DJsUxsVNEyI7SlRrd/JnpZEwumGvezADVCpCdlkbJw/bLBvQ8k4j4CmnyrZZCbhqu0LkYaAJ0oYaKVYi09CygAqYgHan7H089uZL+hjmk7rZhnL2P2OZDQUon1HSR9df0gCXGNsN6KrgcaaNcGmWZdl4nQq6kQtv548THJXEGhkpJDZPpFM02XiOmXJ2bxI8ElW+7aV9BEFI41YWAR9JP15/lKco2X8pRUIVvY/U+7LNuhe1zibOUbDrjkacaIToat/CNQddbbgyQjzfHuXnscojrFwQA7SOdWujmGWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eU5U0SsgDNlohWHh1QHtfKqDN/LcjPXiD0nE0cH6Ou8=;
 b=U6N0PGJdFBRsp3Z2UA2Z5t1+aAG7fNJ9BXV4t45IY4mp0IoygCgAaaMmVmYDGyf4e6/CUg685OeZiCEg0l0k8lg72znM4vvwgCj+yezjUJEObXyPwNcGaVvDcde1VEXQxt94WVd2dfgUxPiFWYMugeAXLTnJ0A6hcAEMZqrKL9DnDFomzlF9lkdANZRlrIb3BCxz3yVVukUw5l0WlcZ642nRC8gA7xZhXIw6iaM4BpSA3H7cBXHtjYgQdvFKrT5l+fYXFdxpQFlK5QhwdzUJScsMm6cPeeTzR9x9lqR1kFogAVpiJ3Ihv73OkqHvXQ8ZWEGSpzG8RTqYMVz20nTaeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eU5U0SsgDNlohWHh1QHtfKqDN/LcjPXiD0nE0cH6Ou8=;
 b=AjvglHrV+/qZglN5v7dN5+AVpEyPJiYakbk9Wnmx6b9jWtqiXhV4YWs7NIMByUo3B3tJu2rwQnjhxiK3PY4Moz0iw7Cz0f9A0pQI6J1y5dynyUrpyCRR1DcGIkhrCy+NuD3MfNQDrRKdjqonpmaIQl3IrDOAM8E+qiw1Q0yVBfo=
Received: from PH7PR03CA0006.namprd03.prod.outlook.com (2603:10b6:510:339::25)
 by DS7PR12MB8345.namprd12.prod.outlook.com (2603:10b6:8:d8::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:54:15 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:339:cafe::25) by PH7PR03CA0006.outlook.office365.com
 (2603:10b6:510:339::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:54:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 10:54:15 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:14 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:54:13 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 13/34] drm/amd/sriov: add IOVM driver PSP command
 submission
Date: Fri, 4 Dec 2026 18:54:07 +0800
Message-ID: <7ec6691acad04a45a12c36317851c57c60621b2f.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|DS7PR12MB8345:EE_
X-MS-Office365-Filtering-Correlation-Id: 823abf8a-1a56-46f1-3824-08df51f4f01d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|10067099003|261021135927099003|261022113327099003|261021130227099003|261028144727099003|261021121427099003|261026135527099003|261021123027099003|261022115727099003|261021133027099003|261022075727099003|261026130827099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 4j+T0wFjwM0xvG7EOF+Y673CLqC+tWdCbzg6cRZjHYp/wG8taXwgXvbgTWF1xqjjYj1fK7xvWzXChFLXY9pRf/PCs7H6cLOS/AnYNvAXI+9+Gl4tmHsbhfEoZCf1/R5rIq9/AVSGgvsqM+97wtLjTyB3FcHY9ouWYIt7kFSMwcnNCM5pX28muyEgxlYLToSUgwAM8UGdEcj7FCu47K/w2qSUheKchkcsio7LZmWukTG/H6HEy25f4OQrl9VDqr/0uEkx5A7RE31UYc+YE5TkB4AFleRzkBW2UYQWhCWGBb28q3Pu8KwUol8y50W+vsJl2i7s3xNLnub1jtHHpv66J81SAFC4+C2OUnccUpt/xzLnl3s2R3UOW43I0g995duhgQCmqtLSScUgxgV2VcySpnbue39uGUQ/5w6It/Edo3i11pIyjh93v+uvsD1tLT5pLy3RCmOAlc+WmYfFRuw2K1rzSTrb9MpJRUhL7vhFoNOug1ULKBMDrkTxPvYDmnND5VZRTF0iPUAiO5kAr/X6NLiuYdgFdepSo0r7wV2BR/trp/WFvMLxaZizJVuYLDdP44SBCql/Rrpe4+vF3wwXb5YaDjP5iS1ObfbPydmztCHDLAA3Jkuc39MG5PDGlp6ly7KztRk9g1n5GMyvjgZ9agcC7he88HwFRKxomyxC0+Z3jYn/8pRQAFA7qZR1ncCyYkTyF+aQL8Q11t5yWrMqmg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(10067099003)(261021135927099003)(261022113327099003)(261021130227099003)(261028144727099003)(261021121427099003)(261026135527099003)(261021123027099003)(261022115727099003)(261021133027099003)(261022075727099003)(261026130827099003)(261026140227099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fvCTjBnc8Qn895FRGNdQF0sULDW9oXE3Ug6XbRCo2wsssObiaZmTlPtZ0MoMMguUJnSovJyVa+IxEcFIqwAstH2doXqK++eyK1QKvCgDIayP7yGt8ycbJi72Lnr7OuYfttLnEn/UQq1MS8X0tdoxpD+xGtQnISKHipNaOfrnGe/u9oYb5IeKrr9QS+j6+NAA2Vme8JzuBo3aMFThxLk3DAln/omLjcaBl3ahkaL4ucQy0eRVpOjWwfRlFQjTPXCnW0rmtQTv6XSDUUW7/q8bCVdtKpJuwzjAIgB6oR/zu2VgK7ZdyxSdnBX/mj0tneLm52/h0UMcpYVYYJ3e101oQ101pj7w7Qo+pmfnzzTSAl73if+b2V+dbK63VY3PXAx2IWyypxIFCXjcndO9OSKuKPn2b8FPHIxxdEUTxse0sNL1axb9ebX7P+UgzMRKKxDz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:54:15.1093 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 823abf8a-1a56-46f1-3824-08df51f4f01d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8345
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PSP-side IOVM driver command submission path used by SR-IOV IOVM
transport.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c | 30 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h |  6 +++++
 2 files changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 93f6452d6154..0d05444f565c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -4020,6 +4020,36 @@ int psp_execute_ip_fw_load(struct psp_context *psp,
 		ret = psp_cmd_submit_buf(psp, ucode, cmd,
 					 psp->fence_buf_mc_addr);
 	}
+	release_psp_cmd_buf(psp);
+
+	return ret;
+}
+
+int psp_iovm_drv_submit_cmd(struct psp_context *psp,
+			    uint32_t iovm_drv_int_ver,
+			    uint32_t command_id,
+			    const void *command_buf,
+			    size_t command_buf_size,
+			    struct psp_gfx_resp *resp)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	int ret;
+
+	if (!psp || !command_buf || !command_buf_size || !resp)
+		return -EINVAL;
+	if (command_buf_size > sizeof(cmd->cmd.cmd_iovm_drv.command_buf))
+		return -EINVAL;
+
+	cmd = acquire_psp_cmd_buf(psp);
+	cmd->cmd_id = GFX_CMD_ID_IOVM_DRV;
+	cmd->cmd.cmd_iovm_drv.iovm_drv_int_ver = iovm_drv_int_ver;
+	cmd->cmd.cmd_iovm_drv.command_id = command_id;
+	memcpy(&cmd->cmd.cmd_iovm_drv.command_buf, command_buf,
+	       command_buf_size);
+
+	ret = psp_cmd_submit_buf(psp, NULL, cmd, psp->fence_buf_mc_addr);
+	if (!ret)
+		memcpy(resp, &cmd->resp, sizeof(*resp));
 
 	release_psp_cmd_buf(psp);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
index 666b79fff4b1..305810fcedf1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h
@@ -629,6 +629,12 @@ extern int psp_wait_for_spirom_update(struct psp_context *psp, uint32_t reg_inde
 
 int psp_execute_ip_fw_load(struct psp_context *psp,
 			   struct amdgpu_firmware_info *ucode);
+int psp_iovm_drv_submit_cmd(struct psp_context *psp,
+			    uint32_t iovm_drv_int_ver,
+			    uint32_t command_id,
+			    const void *command_buf,
+			    size_t command_buf_size,
+			    struct psp_gfx_resp *resp);
 
 int psp_gpu_reset(struct amdgpu_device *adev);
 
-- 
2.34.1

