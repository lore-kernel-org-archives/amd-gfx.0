Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8D7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ugdc+ASs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F1310E248;
	Tue, 15 Dec 2026 10:32:29 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010069.outbound.protection.outlook.com [52.101.56.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3257E10E248
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:32:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wtCkCMbV8eDHdFbfXE4vWpOME++CHxT80n71pZ9RaAfmf8HTLm6srsKQvQRzSwjm6P5nzntfAkkWzo3kc5Isyk5bk61iO3+OKOx4ZQhu00JgQCgcswSRpwmkiytu4fnKuBnQVTlc3+SLSnizo0EI7Oyz4OBmO2f2QpXHt3fO81OcUpNCDPpKbtIqCWvf4D/JTHCEFHhC2Zd1HO9ANgkQjsWUA4qrQfnmielRvTlP3JG0/6cJSPul0QMcJwF4UINsPVNh3ldq5kkyevRSNiyqag7/CTs9nr6ZsjVKB3wuU+zg2XBAnO0Xsz13J2pl2mhmyN+KK/SxEWczL7zcsFEKnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G9d+C9ILJ1wzHqc1xMflU+xqmqrtyWrQkcn2htV8KS0=;
 b=w8bpWbzDmslUtiBUIDCIFgraAnVyVpUVvuMHDkPwZuNSZ5ftvP8sZ5uQiVFUh8f2Ji1FoHg57/Nncoval7CaB9r0Z3jGQpxjfeDYcKlbcE0bEJ5lowXIerohDm3ZqVkHPrfRma8zATDS1Dk9loExSBaKKSI+TWsC242/wklYUWe50jh5FOuf+ijWTGIEk0SJb5+ve9HNeH8yy7NxxgnveaUY0FHyCQQhxd1gagruMLYSC+P48ueZoyHbKvvuwW8v1cl7UNTmf3u3kDTGj1kiY+1imDpw/Wsmzwr5Zm80WgPd/LmzSgyMNlR/+fqo14PWO4RIvsZExdxoXBdw4JyMQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G9d+C9ILJ1wzHqc1xMflU+xqmqrtyWrQkcn2htV8KS0=;
 b=ugdc+ASsyvbM/q94GkFGOXmHMmbu41fefJ9AtAypFk4+4zEFJC4PJXZPYMPmy3MVDshI2mNxyturh/pRP73RnBida9G0vAYwF0SFJ/LliZO2JYl+BynQqecDQEpm6mLwLxndSCoMHeknV/5Dgrp6uiPhNskYGyxvVbm/uWfW8Ro=
Received: from DS1PR07CA0025.namprd07.prod.outlook.com (2603:10b6:8:44d::9) by
 DM4PR12MB6111.namprd12.prod.outlook.com (2603:10b6:8:ac::21) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Tue, 15 Dec 2026 10:32:18 +0000
Received: from DM3PEPF000265C0.namprd03.prod.outlook.com (2603:10b6:8:44d::4)
 by DS1PR07CA0025.outlook.office365.com (2603:10b6:8:44d::9) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Tue, 15 Dec 2026 10:32:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265C0.mail.protection.outlook.com (10.167.23.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:32:18 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:32:18 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 04:32:16 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: Ziheng Wei <zihengw03@163.com>, <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Emily Deng
 <Emily.Deng@amd.com>
Subject: Re: [PATCH v2 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on
 disconnect
Date: Tue, 15 Dec 2026 18:32:11 +0800
Message-ID: <20261215103211.2129240-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215030755.276310-1-zihengw03@163.com>
References: <20261215030755.276310-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C0:EE_|DM4PR12MB6111:EE_
X-MS-Office365-Filtering-Correlation-Id: 859426e0-2393-45b9-98e2-08df5a96b1d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022113327099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: RZIUB0VrNKGeBKnkPGuSdvQ5IRac4v55TPkfkDKlKVnfXJcDsPgK7RP637zMsn+rep1/dnwzBnGES6x0275g6ULkO3GF7uZWAijaSCjOLwh6DEMYbcDqzEWo4RgYIDDID+r6DCnUO1VNgqSglBJmqhHG5TcbQvPo4jFrlmuQZLV8BJS4MS6ZfxDoNPXQNSMLicsZl9pPJgX+M/Tl5bF6yho43ARzPIGL+WK4itIjRFGM8gRuB3e5mCq4Vu63V43l3VD9Wdy6tvWinatZ+RTHalDtAO6zvWSRvF+wiBU3ZwAs0JaPYAnw+Zfpm6aEm4kmt18ZwAjfy13eeY9sgYR58pYXPNDOVELK1HHYhNcus9mEvaCrna2UOtODa+0FkIs7Bjo5wgLa8BS5Y4IKprCZukNxEfrz0KCL1j4pF2nJhsmJdu2wbQ2g3bGIA9k9Cg6o2tG49t7/F4Ri5xLlNeclRfkt3Ere/VPIbBPmJyBkqMpW10civ1lHM9CcdYwCzPBDOjCv46vxNI+bcCdODJYMtfblIoqhlezK2SuxItE9wC55BNPcF0ILz+cUY/VeS6wX4YLr5i1FWlOSlCP4XgfH7FK5I6cI1MmIHUvR2pWjFPCaqnSA8wkUNNi6e5C4sMZbt2UkcnQU+ZceBu54H3/6oQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4UkPCRkJawp0o56zbGB/GKRvGlq11AdpTdHV7VR4HI15ZyUEY3JgM87DqCZSA7ggXFL1A2+2mbBqg5e84cTjfI06XVpPW4rxmOJupgs8xRQCclIb2SYv8U9THd34VkQZQTzE6Oj5hnaHRQ1JyC7w+LRVfi6Ug3ESvT6NPwLxZG259tKBpwaif+Ar1gXQulC0lV1Nz0h4SwICwdBUi05qNBkdRNqUtX8tll7tHAuFrkrhPTTluEva+IdziwHyyL2Eotrx6bkip06ZywnKFfhTbj+M5zmA+zeHVWGaCLjRryeTK1ph1Hty6Y6MObq5lQbdYpxr8YIcns52bjnGr8z0nBcX1SisHwZSfWUdnb2nV/JqDaQfLpFyF1bS5C9CwZXlra8F7L9YL7dGlOON0IluDyWp5NOwmIzrtWWt/+phU9pTTNNBJt3FZvIXcvfVRTtw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:32:18.4915 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 859426e0-2393-45b9-98e2-08df5a96b1d9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C0.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6111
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 11:07, Ziheng Wei wrote:
> Both xgpu_ai_mailbox_trans_msg() and xgpu_nv_mailbox_trans_msg() clear
> TRN_MSG_VALID and spin in an unbounded while (trn) loop until
> TRN_MSG_ACK deasserts. When the PCIe device is hot-unplugged, register
> reads return 0xff so trn stays asserted, hanging teardown callers such
> as amdgpu_virt_request_full_gpu(adev, false) and any bad-page work
> synchronously canceled during device removal. xgpu_ai_mailbox_trans_msg()
> has no early exit on disconnect or timeout at all, and
> xgpu_nv_mailbox_trans_msg() only exits on 0xFFFFFFFF in RCV_DW0 or
> IDH_RAS_ERROR_DETECTED, which fails if the PF leaves TRN_MSG_ACK
> asserted while the device is still responsive or if RCV_DW0 differs.
> 
> Exit immediately with -ENODEV when pci_dev_is_disconnected(adev->pdev)
> is true, bound the ACK-clear wait with the existing
> AI/NV_MAILBOX_POLL_ACK_TIMEDOUT deadline returning -ETIMEDOUT, and abort
> xgpu_{ai,nv}_send_access_requests*() early on -ENODEV or -ETIMEDOUT
> without altering the normal poll_ack() -ETIME fallback or adev->shutdown
> teardown handshakes.
> 
> Found by LLM-assisted static analysis.
> Compile-tested only on x86_64; not tested on real hardware.
> 
> Fixes: 48527e5296ed ("drm/amdgpu: refactoring mailbox to fix TDR handshake bugs(v2)")
> Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v1 -> v2:
> - Split out bounding of xgpu_{ai,nv}_mailbox_trans_msg() ACK-clear polling
>   on PCI disconnect / timeout as patch 1/2, per Sashiko review of v1.
> - Rebased onto amd-staging-drm-next.
> 
> v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
>  drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c | 16 ++++++++++++++--
>  drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 12 ++++++++++++
>  2 files changed, 26 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> index e9e3bf792..77c911965 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
> @@ -129,6 +129,7 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev, enum idh_event event)
>  static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>  	      enum idh_request req, u32 data1, u32 data2, u32 data3)
>  {
> +	unsigned long end = jiffies + msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TIMEDOUT);
>  	u32 reg;
>  	int r;
>  	uint8_t trn;
> @@ -140,13 +141,22 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>  	 * will return immediatly
>  	 */
>  	do {
> +		if (pci_dev_is_disconnected(adev->pdev))
> +			return -ENODEV;
> +
>  		xgpu_ai_mailbox_set_valid(adev, false);
>  		trn = xgpu_ai_peek_ack(adev);
>  		if (trn) {
> +			if (time_after(jiffies, end)) {
> +				dev_err(adev->dev,
> +					"TRN_MSG_ACK did not clear in %d msec\n",
> +					AI_MAILBOX_POLL_ACK_TIMEDOUT);
> +				return -ETIMEDOUT;
> +			}

Please return -ETIME here and in xgpu_nv_mailbox_trans_msg(),
and treat -ETIME in the send_access_requests* early exits.
Every other mailbox timeout in these files already returns
-ETIME. -ETIMEDOUT matches AMDGPU_RETRY_SRIOV_RESET() and
makes amdgpu_device_asic_reset() release full GPU access and
retry, which is the wrong recovery for a stuck ACK-clear poll.

Best Wishes,
Emily Deng.


>  			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
>  			msleep(1);
>  		}
> -	} while(trn);
> +	} while (trn);
>  
>  	reg = RREG32_NO_KIQ(SOC15_REG_OFFSET(NBIO, 0,
>  					     mmBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0));
> @@ -178,7 +188,9 @@ static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
>  {
>  	int r;
>  
> -	xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
> +	r = xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
> +	if (r == -ENODEV || r == -ETIMEDOUT)
> +		return r;
>  
>  	/* start to check msg if request is idh_req_gpu_init_access */
>  	if (req == IDH_REQ_GPU_INIT_ACCESS ||
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> index f6e99b07c..f1db943db 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> @@ -154,6 +154,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
>  static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
>  	      enum idh_request req, u32 data1, u32 data2, u32 data3)
>  {
> +	unsigned long end = jiffies + msecs_to_jiffies(NV_MAILBOX_POLL_ACK_TIMEDOUT);
>  	int r;
>  	uint8_t trn;
>  
> @@ -164,12 +165,21 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
>  	 * will return immediatly
>  	 */
>  	do {
> +		if (pci_dev_is_disconnected(adev->pdev))
> +			return -ENODEV;
> +
>  		if (xgpu_nv_rcvd_ras_intr(adev))
>  			return -EBUSY;
>  
>  		xgpu_nv_mailbox_set_valid(adev, false);
>  		trn = xgpu_nv_peek_ack(adev);
>  		if (trn) {
> +			if (time_after(jiffies, end)) {
> +				dev_err(adev->dev,
> +					"TRN_MSG_ACK did not clear in %d msec\n",
> +					NV_MAILBOX_POLL_ACK_TIMEDOUT);
> +				return -ETIMEDOUT;
> +			}
>  			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
>  			msleep(1);
>  		}
> @@ -212,6 +222,8 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
>  		dev_warn(adev->dev, "Ras interrupt detected, dropping request 0x%x\n", req);
>  		goto out;
>  	}
> +	if (r == -ENODEV || r == -ETIMEDOUT)
> +		goto out;
>  
>  	switch (req) {
>  	case IDH_REQ_GPU_INIT_ACCESS:
> 
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> -- 
> 2.43.0
> 
