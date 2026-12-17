Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4DF606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=okwRhmMG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2992010EFDC;
	Thu, 17 Dec 2026 17:42:14 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011015.outbound.protection.outlook.com [52.101.52.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBDC010EFDC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:42:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sh9CpxBONq5aif5RX9uC6CWEav2+RL4nGPYl4PO7Z3EMyiBFQmte5pxNO1iOp/Pf/cuN2y+aLc40VFc/2p6KUypk92mBn75NuZLn9w9242LsIKTKYG5Mk5x47DH7xD5d3b5Eo58/oeUaoyktcPlS/SvjadUZReH5mJK0Jl8CGu6/GYv0X0a4D0UQnO0yRKoioy2S7u45senRjuhH7DBG+nNUV4O4ZCs8oN7j5/+Y09kC3K2/HptXZ2TO10JEA+IKGfXfonuUQEgyyrFBRiuVqeDr3V10MNbqhyp8z4gYQnIK8LpbcsG+ZvVzVdnprvrFOUX6Vq/qoyg/cKnNEw1Hgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eyalIqH6fsRMtjRIVQMTp2X5sqSRlo8STQaHn5MJyA4=;
 b=aPGSdAFrNorj+2bbK8xJDZpfwnxrkcDqKk0s/fGwrbQfTTxB9zIld0mezljZsvqnhYIYJvvrvKfZEqlUvfdu2rlKSu2VgTvUngsHTLhEYRCWASnhVNjCDsipKO3jyIhRAXLJZfwEvZxvc2i6ur17B5GbXP3UOIZcpkEKkc8l3w7iQ1FahBpIlWhwwU4fVJhrvvytu0v/qSzKbWyn9E72BNIbs/5gSIEqonS2XAsY7JdRpyMbZZMLqdfry/I5+sJxc4kuNPDe2DNzRrxGJLsuCinkDHMfYqifq5E4DbDp9XG5eHQWpRPJWU1S/1rKUaYfP60JSZ8RMnWNobridfGeLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eyalIqH6fsRMtjRIVQMTp2X5sqSRlo8STQaHn5MJyA4=;
 b=okwRhmMGVeKm01pLiiDeNGM2Xp9ubjC/4YFQyQoS6syGx2HHIgSPaRTNAx82pVqrYf9MkRi9nCQG5nF2uHCz5yWb65+Unm6Wq40xgNCLQr5YffZlR39mXbvRg8PQsTfXH2giOacQrtgDBkPBmcJ9JtxBC4Ks9yPlX/Qpa15HenE=
Received: from CYXPR02CA0058.namprd02.prod.outlook.com (2603:10b6:930:cd::27)
 by LY0PR12MB494755.namprd12.prod.outlook.com (2603:10b6:404:231::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 17:42:03 +0000
Received: from MWH0EPF000DD30F.namprd05.prod.outlook.com
 (2603:10b6:930:cd:cafe::30) by CYXPR02CA0058.outlook.office365.com
 (2603:10b6:930:cd::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:42:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30F.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:42:02 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 11:42:01 -0600
From: Abishek Naathan <anaathan@amd.com>
To: Alex Deucher <alexdeucher@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>, Alexander Deucher
 <alexander.deucher@amd.com>, Mario Limonciello <mario.limonciello@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>, Christian Koenig
 <christian.koenig@amd.com>
Subject: Re: [RFC PATCH 1/3] drm/amdgpu: re-allow DF cstates after runtime PM
 resume
Date: Thu, 17 Dec 2026 12:41:16 -0500
Message-ID: <20261217174119.1126-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CADnq5_MQFgveE=EDp05H6if41yztezBzhCJqXjFp9Nrm-4iWXA@mail.gmail.com>
References: <CADnq5_MQFgveE=EDp05H6if41yztezBzhCJqXjFp9Nrm-4iWXA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30F:EE_|LY0PR12MB494755:EE_
X-MS-Office365-Filtering-Correlation-Id: ce284b29-ef26-4692-e4f5-08df5c650f71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|56012099006|11063799006|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: OaoroVfM+1tSfY8Bv1ico7ktj8qRJGosjfdg9l+gNpS6u453SxGO5QS0Sw+btfe/J/sBfAgtXqNVe3a2IFpcLQEAkOzX21GvbR0T7FvELGr3sborNAsLCr5WNDRs8KqLvlnnw/yoWV/M2OkyQhMsUb3eb8IJQrAJ+HJj1GyXnq176eNw/qMQ9dlUswD1BYut4AItTAasXZFoDIBd1kuqkYkj6E6e9wK3SzRceRlnqiHoAPdVlQV9ee6gjS3pzjuVXxuVLMVeoKMyV+o17SCacmDOITx3Bhyv84e/kvJC/tfLTj/vjCwgW7rrmoVR6g29Xe3RxyBdQwuvvY0MpIFyR/Gm7LQDJgC6s2LDAjvQeZVGsMx+KAJQ/6ej9dSrA4WREaycMwDPQyYehCmouBCULlaOyhlGJDTBw/oVeRYr9fREerEP5gmm/jOGHD+au411OXRdJkumylzMVvWG12aJ77PLLFrQwVCL1DsY8SpDSCqXFb4n45udMrwNPM6C37OEzSBl7w7wuU4R9DKAQ4WLc2tWEzN9dofQ2QZShor5Gn+8PHwGAqNGcdpS5p1aqiHKV0z1aXj7rA4knVlZr3RJXpBGEx7ofB1BA4HABReukoYCN2l+rTvDBiNlFoGLpy1CFrVCKm5IfMjZ/RID4q+G3t55Gmn8JDVZ+MiTAc+o6R94XCItmfG0RuZd8u8mVz+v
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aWBM4tcvFDXB1h3EQIMi/Kbk34JG/a9bLjNRIPme/vJW9zj6xS4c0OhaGUu9RF00lkk52/aBxX7EKgzhU/u8IKBwwE4qO0+u05XC97KVcVHFA9sXJR1/junWF2Tl8NsrCG8mMs/i3e0Jlmv7/I+WNVJvFrwG7YeBggWHFotrQt5tSreeThaergqPVE4jIZ5T4r7fOKm2oPrcHwyyrId9Z95Dd3rlMSjRW+KVmSYNXFDdR5+BNsmGG1ndMQEtnMoms9y1CXQGJ23wbtrhwIfYqtSo/vvOdcyu3KxwpMvHx/tdFyGT+OX6AbdBjs1hnERO068AxdIMK0HNQ5xDln2p6rnt7Hmy2zhRPFO1DtBZehHDJZUZfYtQjGuIN8z8Bn9rUKfX2olbGzgbtvzKRX+Fjya8q9VK1T3GJgZS05Y37+KVGuZKyd8N4fFltw3ZcV5K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:42:02.9375 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ce284b29-ef26-4692-e4f5-08df5c650f71
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB494755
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alex Deucher wrote:
> I think Sashiko is correct that this probably needs a fixes tag:
> Fixes: b31d6ada8346 ("drm/amd/pm: disable cstate feature for gpu reset
> scenario")

Thanks. Will add that.

> Additionally, I don't think you need the in_runpm check.  I presume it
> should be done on resume in general for symmetry with suspend.

That makes sense, I'll drop the check and retest S3, s2idle and
runtime PM before sending in the next version.

Thanks,
Abishek
