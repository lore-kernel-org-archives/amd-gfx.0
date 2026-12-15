Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89C2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RiGNKKGJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BABA1122B4;
	Tue, 15 Dec 2026 21:16:06 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013046.outbound.protection.outlook.com
 [40.93.201.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D2181122B4
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uEQZxXt7+P/i8/lh0cPubJeECecAbaodFLTmYqNswHOSOsYubV43rgor/o+drovQTZChl2rdpi2i+AQbWu2tUuIr6DgpBoOLyFDyqhtSDu+/sTmU56tSGZeg6aVZsWxegqNbgFMK/2ulHTnUyazhrhbxyiH0RVUQAmuBqft+Dj86V7g7m+7lxTIU1HNa1VsAm487a6CEVzrID9ruxH9ZJxlvUwx3VLHS8HZCV76WcEbBrU3oVSHPOUGp3H+NhEb/z1vJsM4ta9Q0dSR5XiVEODA/roazHNtpyCbOJiPe9cvXUpm4mMDPTgCn9ZVkJ8dPL2Emdxe0HNE+JikTKPfcwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XoBf7ylyaKRS1Mjk0itNVbsnM/EetyAg2YAOD6ElBTw=;
 b=s9G9z2NNSvofarqUDk9iw42qYbkkKrxl1QiRQDT4FZgDeWuHlYAcr5pqRAS6LBFFsLULagJ9VkWxjSmN9zJSxuRlUHSj2CBzD+DQygB9JCunsxlMR8F07wQyz8uGDh0yArwOUX1OvVqRpDwNU5V65LLW3uObQse6KaFAY5JgS5Zx4C/hDPKEnFHuJBqiDtQWo6x9+JV8ogwv2pIOsUkD6upW6g1FWBJGhzSXl7RaMXV2xg2sCWmvXYVBAfSA4newEbbHetI9p3ytKu1nRg3uo/nyMrkVy22y2pPON30CuFL8K1tUh43lx/N6QvbiynDntGKFGH48yLWmJM+r0IV5og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XoBf7ylyaKRS1Mjk0itNVbsnM/EetyAg2YAOD6ElBTw=;
 b=RiGNKKGJvTw1Z3HpmPQhfyQeNakx7yUe9RrsYT2IvItdqy6b7aUpLWgJkDMpUmKXHQDERmWneX2to/IV3jkKNRc+SIrxkQlL1bf3AlzYni/hh3Q1sOikqBG3Y7l4geXkq5tYKr5vmGb2IaUP5Yc7q0SSP0iaoSOP9ittcgp1QIo=
Received: from CH2PR19CA0005.namprd19.prod.outlook.com (2603:10b6:610:4d::15)
 by PH0PR12MB5605.namprd12.prod.outlook.com (2603:10b6:510:129::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 21:15:51 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::45) by CH2PR19CA0005.outlook.office365.com
 (2603:10b6:610:4d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:15:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:50 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:35 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 8/9] drm/amdgpu: add NVE queue types and context support
Date: Tue, 15 Dec 2026 16:14:56 -0500
Message-ID: <20261215211456.2959135-6-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271313@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-9-ruijing.dong@amd.com>
 <sashiko-outbox-271313@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|PH0PR12MB5605:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b980a41-02f4-4931-8953-08df5af09897
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: S4VhqdBJUhXGhjPWvk6lHSJ6O1enPTJrZnqZfhLm0G3x3Be7YA/xsCYsJFwIlJ6NmuV1HkXLEEcPsqxRKJt79UbOyrdjLwvEvbKAHlxL0cNugxNvVwNBDJWYNwOG9rc7spvJksIEu8prNZm9z6euPrw+1IOb2MvmJ1IELYwku6gK89GtWV+eCfUWsLwYGJvFtjT3DzAJXfVeCQaC+3gFKI6gc8b5HT3BTmtJhNGiOytbMfqVLM1FcCry/KNc3SN4APGMMFxgPtn0LML/qXYxPC50/nkFhMkKJ2+hujvG9JNiTGkJsCCvwkEEkYWvpJJ88pxrh5la/moinpkhx9hUd/WNQfcQeVPwn9JR9uNUw6s0qqbRJJ80eRYoeAWnnjNaOeFhHPAo6OUlOlfzFCUXw9TLmKxGObr5vw5xOzDsQInh6XUrxDAhFvR1XsfYHIMDYCxlA9RTCEKGdmD7dQ3xzGKCzAkzC6wkF2PJ8y+9ZtXjXICRCZpDKvT2SevGAGMN2vaFZJlGAEuyoD59Vdo6qhTwsfknOUyBiE8sB4g0lt8pJ6A2U5+C1qNIhepsLy5VIrv3C/DPk5Eq41DQzuxakVII35y8NrdPctauwqn9FQysCryEkMgXKe3ZuceUBOzoW/+MUJrUxvqUluMGupZWq6gm5J5/yxsTGW/W6QHXnGniLkJGGwBjXs3F4WBYkQuXXa+oja4Acc22KHwp2jDXTg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: seXi634MX98eUd9bTLJjOSPXRy+muW6N35VvlUc3aJbYgtl1w2b/cTOsUGg4ZWEyNtkmLZZ2wBBFeXJLGVANk1w9T+YCSIh2LGAg2mCwx4JcJeisib5IE+9wyNZyIAcPZwOowCt2pIdELKTs5/F8YJrvzxRjc9nUZKrd1AcbUCFWZPj6qo2SgZLNrrjeYuR5vUFemDyXPo3hk85clSjhJdcqVmeE+eQw1z1vLQGA7R4QTGPqiFqOlfSFoHDjswOMxANr7+fo0S+pd3M1VVl3OSeiVYzMBAOFQ9JzNT6HEotl2eAxp0Ke69bYJE0xp6dlT3EBazU4SgOHcBFKSODXXdx1GTFfC90oB6VI5w3h6lFkojBcAVY3EagGLX1hcMf/BI+HAsEO8jxrMZDZVv6ag0fFVBHllx7evihXjbwurPflxwxC7KKx0+UanKeiG6iB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:50.7761 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b980a41-02f4-4931-8953-08df5af09897
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5605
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 19:07:50 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
>   ring submission

Answered on v4: on the normal path only ring->wptr_old can go stale, and
no NVE path reads it. The other case needs a failed power-on first; that
queue's jobs then time out, and the reset re-initializes the queue's
ring context before it adds the queue again.

> - [Medium] drm/amdgpu: NVE reset races with direct IB tests and
>   reset_domain->sem

Answered on v4, as on patch 6: amdgpu_job_timedout() does not take
reset_domain->sem for any per-queue reset; amdgpu_vcn_ring_reset() is
the VCN equivalent. The instance reset sets cur_state to
AMD_PG_STATE_GATE under doorbell_lock before the power-off; the queue
reset keeps NVE powered.

Thanks,
Ruijing
