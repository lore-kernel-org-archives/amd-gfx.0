Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7095E606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 07:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HLQlzSFh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9361910E0E4;
	Wed, 23 Dec 2026 07:35:39 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012035.outbound.protection.outlook.com [52.101.43.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74DD610E0E4
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 07:35:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vHoEaYiHm4vdp8oez0tDioPE/Uv/LHRR6x2vrz9hR41iUfvPjNdE3F9hQ91TJ1EyRpaulw1ocLfop27ttjQE8ggBYEopZKHS8ebCfcd3T20Qsc72VW9U/NSV5mS7fdYjYR+nzH/ZkgxqAGgnWlD+1GwfihKC1/1KeU7kFqCQOWXsnKCNUnBkub2hqFwOt9xGDRHhARnH+yKyUyfaelOu33p+931DT9wViBnowlkMJqXXUAsEgZDqAdYSk2mZCB3ZhDRPISCprpNPyjArL5ZNAkgsXxPXZplwKg+A74ZrsSpoqYHdVlry3hu37OcQ5Wf46Qo5w08WD5RqvR4gtoca/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gLo1tg49Dj1tyHpqLddR3bKQ3YHawBPZ0jKMBKqkOso=;
 b=d8q+AIL26E9vBfSUHSNqe6cgFM3hOfayB7oN/1oRP1RsB1SkQQuvW9KnpTnXjd2/IUZ9Sos0RRf9lYMLX/5FcpjVQ8pm5kcFRcDMxzE7B66iz87l6HKkq+425GGyl9VSX55T1ySPhdu28hDe93NR/x+ngb5nhGEMbSrctOcGLrYW52VYAJDjtcPemthtujt8jzEyqiMLH6VbVqsAGTOxjA6tJZB/fgBdMVpmkrYfBM5CqHmgQM4BDZZx75+gVATPIf+WoMlOUapKAXGWu4KE0Csc5h37S1GR2BX5Bb0ZVfKSBeXCwqv5nDGBY1RBpMeQwfcVrkOSsfQRKOThxG4qtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gLo1tg49Dj1tyHpqLddR3bKQ3YHawBPZ0jKMBKqkOso=;
 b=HLQlzSFhqH3TB0kqCY7y40B4wArdvUb2wady0Bbq/3t5CLcDED5ycUe6yPbVccjZPhCHNRwvVY78qNYiqHILkt5J1T6KYYwdiu0k+Ki0LAbEGtan2ayFMzmCk+uWZXclIJx1G//SbodiPPOjTUX7H66GPy+ppIZaiFFBWSK6Qv8=
Received: from PH8P220CA0051.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::34)
 by CH2PR12MB4054.namprd12.prod.outlook.com (2603:10b6:610:a6::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:35:28 +0000
Received: from SJ1PEPF000037A2.namprd04.prod.outlook.com
 (2603:10b6:510:2d9:cafe::63) by PH8P220CA0051.outlook.office365.com
 (2603:10b6:510:2d9::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 07:35:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037A2.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 07:35:27 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 01:35:27 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 23:35:26 -0800
Received: from br10-5-1-emily.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 01:35:25 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>, Emily Deng <Emily.Deng@amd.com>
Subject: Re: [PATCH 4/4] drm/amdgpu/gmc13: read IH_VMID LUT directly in PASID
 TLB flush
Date: Wed, 23 Dec 2026 15:35:25 +0800
Message-ID: <20261223073525.573735-1-Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182518.1351640-4-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
 <20261218182518.1351640-4-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A2:EE_|CH2PR12MB4054:EE_
X-MS-Office365-Filtering-Correlation-Id: fa313617-4780-4af8-5ff1-08df60c75078
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|56012099006|4143699003|11063799006|22082099003|18002099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261022075727099003|261102123227099003|261026140227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Ib4ry921MPQNIPyjhbfzG2RUuq2eLx9saojNuFpFq1hRHk+P5nZOyOsiSQNS7xJCteoFBLkcO6Dc81RQTvxLtpMvk1IeG1r3uO+22Y6pRVVkXo6MJC3DtG3uYJ0WBfzBsGGDrgK0yNiqdJAKK1izQplIYCx9BpXXq34jnRdDtSjT1nLKfBBwUglQOviHg8kXhGvY6oB9xiC6KGiZ+r1Nt7xInfJKf9pfPVagEieKgShjDO8Bu6ID1k3rpuF9jwp7jDbtrKKyphpYd8HiXFGqflo8dFK3/uhqW4EGB7zNA3cpa/yy7/zXzlLRiVdC/OyowV3jOglg42VsgeDVt/cmLeS3VCb7UCvCfoVqrJHHx51NWiA+WpN8VqPo+Zd9SWSvUCNHqGqZDCsFFPoVUIZCJNH0QdZLXopFvyEa3LoV4284gyAcTqRYy3vGrxXRE1oAGeRLC5WzkHtxyIMEyoQ9fS6XdIXBIbpVnYuEfldyJmZNLodF09UhpsmEJYDGXoNlMLch4f3ujDrQhTQ1HeuCfXXsrNyRnI8Y40FoqvZ6lx1oa51G96eGVSDvHzhiDohbaOZ/B/oxCg856TPb75WZvZy/BJ2T6bWgwyHA+DH0533ugZu5blmRCRXVefhlXGs46MgpI4zk52T8may0ywtK6v6zakuYm3o/zBeuwK60vUKGdF7LA2bB1dMvDzgciew5Z5C2AlV1Piz7KhdN8isJOw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: l4D3fWn9395H/hUYHCR10IyzgBo9XVofRHKK2NaUIHaBkLeDJhVM/KK8XsIujA58EGXCD5jvVXrNqgg2Aa4/fJzS9pX8I96Yo9jlBjTtYYSKb3C7mjfcNJQksgy+rL3ThH8iwE8VD9sMTSltIlt46NfdFje8HZmlKtC6uRkMnQxfHe+cd5a/mlPVieFK/JZAhcp9DgTj5QHsgvzwTcYZRjYG6/geBk4APCCHqYURGB6aHamSKDqYHivb2+CJIEaO/kPA7oOOuIKEI8H8uQwkhJft9mf8EEx6bh9GH7R6V+I5OKLpJZv2LPGHggkvpjvKpNqI5Khu/DDQWZpEZO2DX4Gdluuwjy7G2+I8J9rnUND6LShvNOceRhPs3EEcteAzgg9Ai0mGlrYIs1hcSgzi5MpwIpcbXQ6oTac0/gWaYaYup3KVRiYTtZfp5DQNji/k
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:35:27.3463 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa313617-4780-4af8-5ff1-08df60c75078
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037A2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4054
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 02:25, Alex Deucher wrote:
> From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> 
> [why]
> On an SR-IOV VF at runtime, RREG32() goes through amdgpu_mes_rreg(),
> which needs a writeback slot and an MES round trip. A PASID TLB flush
> reads IH_VMID_n_LUT for VMID 1..15, so concurrent TLB fence work
> exhausts the writeback pool and the reads fail ("too many mes
> readers", "failed to read reg"). A failed read returns 0, which is
> treated as "no mapping", so the flush for that VMID is silently
> skipped.
> 
> The LUT can be read directly from a VF: it is a per-VF copy register,
> it is not RAP-protected, and the VF MMR fence allows reads.
> 
> [how]
> Read the LUT with RREG32_NO_KIQ(). LUT writes and bare-metal behavior
> are unchanged.
> The LUT lookup should eventually be replaced by the MES INV_TLBS command,
> as gmc_v11_0/gmc_v12_0 already do, once MES v13 supports it.
> 
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

Please fix the commit message. It says gmc_v11_0 uses the MES INV_TLBS
command, but gmc_v11_0 still walks the VMIDs with the LUT lookup. Only
gmc_v12_0 and gmc_v12_1 use INV_TLBS.

Best Wishes,
Emily Deng.
> ---
>  drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> index b548b748d670e..aa94221d9d7cf 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> @@ -175,7 +175,7 @@ static bool gmc_v13_0_use_invalidate_semaphore(struct amdgpu_device *adev,
>  static bool gmc_v13_0_get_vmid_pasid_mapping_info(struct amdgpu_device *adev,
>  						  uint8_t vmid, uint16_t *p_pasid)
>  {
> -	*p_pasid = RREG32(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_0_LUT) + vmid) & 0xffff;
> +	*p_pasid = RREG32_NO_KIQ(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_0_LUT) + vmid) & 0xffff;
>  
>  	return !!(*p_pasid);
>  }
> -- 
> 2.56.1
> 
