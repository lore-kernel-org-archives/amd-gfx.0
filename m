Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650C0606A329
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gwj1Mry2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA6D610F294;
	Sun, 13 Dec 2026 21:44:10 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010014.outbound.protection.outlook.com [52.101.201.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68AE210F28F
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:44:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttzzCpU8Hy1qj2aQJLbMh1nYmdBMAMxvKMTzDc+29J5hR7Crn2KVNkLV7Ejl31ma88gK5fk+2pLytggtXqJbWO6+vgqUVO3YYmikXMhP3bvgnMqk+py/Hg2qlBg5v7LPJ2+PvFebv5pDHlMrhL6fDAe4erPVfPkwxOIFXXNLzq7sLuLiRw7YcL1MX7tcgxbfoXglsExNkn0kXc5fNMH/sWwvd1LLMLGGY64kAfku44qQ2dsJdYPfPZBl1mLWlUKMoQ82YZt61nB3RGzg9z51Nt/Jv28prOuBX7DhC9wOU791JsEvamGxTfAdu0PmTs4F2jndzSzo9ZRzfHhhNQg3SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=egKZC7unKWO0sBM/QHHlUvutho5sP4KvlXNa797zkfw=;
 b=tUdIWz2wahr/UjCTnpsgnkWiqTfVDY9SoLugBV/No3aFdz8uBxzk1Zd4Lqa7kkli7PGbd1qCPbT/5/QUiQWXVLvSBoJ6+CC8ywbNCkLR5AheqQK+71Quk+5dYBSO1lz0eC+5VtRtkt2Zk9Tnu4Ysi+8ZepemprVrbKdA9yVPfMJNJ1MxeVx5IV+GuR7dtLLGhJ0f6082dWdIngAKondXun3Vk8Ou80xbmd9ot7ozJkrDYn10KgIZ0PjAjc1zk3+QSAv7S51cDdLJeQ+e9z1HBcyY5+5Z5i/LZnjg8yP/C/xyd00m8hZ2+XDYY0zSz5r2sqS4XsYzXqUOvKG0J7fPCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=egKZC7unKWO0sBM/QHHlUvutho5sP4KvlXNa797zkfw=;
 b=Gwj1Mry2KOS0615vmOYgcAvOqIufDQfGDf3h0vcGbbis6ZLVRooy26Tk9Duv189Hyy/LCG086GV6J1RHK/pXIZN+iTP/wSIqBTfx4TlBMzoWOUbiNDxYZSVZyd6mZTQDw4nhPJ1DxunTI904J2FGtrpw29++44OrrA51HAw3l+I=
Received: from MW4PR03CA0159.namprd03.prod.outlook.com (2603:10b6:303:8d::14)
 by IA0PPF80FB91A80.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 21:44:00 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::7a) by MW4PR03CA0159.outlook.office365.com
 (2603:10b6:303:8d::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 13 Dec 2026 21:43:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:58 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:52 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
Date: Sun, 13 Dec 2026 16:43:38 -0500
Message-ID: <20261213214338.67562-7-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267231@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-10-ruijing.dong@amd.com>
 <sashiko-outbox-267231@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|IA0PPF80FB91A80:EE_
X-MS-Office365-Filtering-Correlation-Id: dc8e996c-96d0-4ef5-def8-08df59623188
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|4143699003|11063799006|22082099003|18002099003|261028144727099003|261009223027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9bMRfTupT7rum8q8MQnOp0Ns/8IE5Uxctjwh51hpEhLOKWibr2D7oO6BU8XjZ77qZU6VAtYcM/7Pgk784LBEaWcSBoKkiN0aEQV7grmh4FNqLrraNtafLGRj2+DXBvaqinpy9Nj/8kIWM8CfGmgvkz1siHsxbH6sgxjA/9bTskhqsUzdG5apdqD7ImnpzHp+AOaYxNMCOX4SpbGi4Dve8/QwWazqkwa8dgphM2U8JUA2cCnH+Q3Trg7GrsKrUi/DQU+axz2ZVq1OLgIpsBDFFP5QpOA1gP2HUAUCHiq25ewpA0tUxqio6DxLh2BU9mQDEK9afdtKny1bV+2sJPEeRfeatzjxa6jBynFsp/zwDn3CpVOMN8mo5VuwLO61AoMTJzpW8A0oSZ6mzuVnGE/HX1f5pPZUSJosQauSE+2a+nFwW5+uhyLVtI41t5RB+b/Yljz3u7UH5AE4NnKUkJfmF7C+mpn0QeoFyb/h2Cwn/+SuiFYWz9JnBR2UMqzoW0KzDk4fjAPxGlEVGXH3296MH1+fUR11ZubVAhWKam49TnYIB7jit21GFAjmlz2ENu9jfPWedTnL/QFXKJbo5yG5LeX7Iy3w6Kw/bYKHAX31HZqAgfCZw4ZzzeHmaG661O3Zk1ZRQYaR3uSMLmiFVkA/q07GA8z2eEqE8YtjZ9d/9uzRWF2HkOyn9g/mgIo+XkGgdlfs35FQEnrZ5wzafVXULA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XMA0VooTLd+k0ncNk/mGpQnasRHj4TriFxWfhkGv5XRSte84us/WrpLSxhr87FYhueuIOSUjy7fnTwQ90k7cpDXjbMUpEX+k7NhgS4hd4wro8jVu1IRz2xvM59o3g81iM3RDgNW64R3nPl/BlpgoivGUDl3QznAO15ONU956bjvPSJSAtyOCNIaI6h3KOLinrbYvOEENXgKXRi84D4+R63Jepk3jkCt3UTBHo/dTuj63/DuXbd5xs/+emYupS4mKXIFzc5cS2zdxACo1i0V0wYFrmOmvDrDpmXYho6NCs6mxIDrfgd5tn0fLzj/LxMwOB1iRBLtcAyJHhPRjr56YceOo1Z6gTh7GmY9dxjMcsiXB6w+VLPguSQU+/ctgG0fkLxhgJVNXJpw2Z1wlrUUWGS9xQ27GyjSIC1dGMsXFeGC08MlJpRB5AG6n20iJX7nc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:58.1277 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc8e996c-96d0-4ef5-def8-08df59623188
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF80FB91A80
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 20:41:13 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amdgpu: NVE codec and FW queries ignore IP block validity

Same as VCN: soc21_query_video_codecs() checks only num_vcn_inst against
the harvest mask, and AMDGPU_INFO_FW_VCN returns the version with no
check, so with ip_block_mask the VCN codecs stay listed too. HW_IP_INFO
reports no NVE rings in that case, as for VCN. Leaving it as is.

Thanks,
Ruijing
