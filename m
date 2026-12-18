Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E973B606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DmVBFwGw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 794C610E4A9;
	Fri, 18 Dec 2026 17:51:55 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013036.outbound.protection.outlook.com
 [40.93.201.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEDCD113890
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:51:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g5wSLLTrCFFL44a3Hx61obRdykK7J31iYrBUU6I4olf6N7MUHUPUlasbFHyL2Q6+DUMWFqln4VVimXsGWkcX7wDAtdJ9FBtQ6L5TENh0jv/1e26iS0bW8wAHUCJ1MSG6gdGIv8ZKINdWeeB/0o4NP7EFVhDfUgFDFUmJkyDw1D+X9gvedgt61y8xktpYItlBvSuWFVq8Xp1ESr/eLQR/8oL/v/d7mdbpEFAFdQUa1hvfY8vsi34ryxT7QKv4wrXq95pGBLndwjTFZYc02yQ1DM9eQeuW9RR+VemyZfAC1HZ0C/9pVq/q4mPjqcntCtI1dxQ8ZR6RN8HsEyzJZbsisg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=wOWBnaNerU2ush0Fbo7Mc0SWLAoD6BpC8NWM+FrAqtzmSY97BDx8Pr5hgkpEltrbqPUSiZe2Km4f9LI6m4D2RyNU5EBcnjzj8Ph3Es/dP6PIAF0is6NrmDbGhjsfG3ASJ0Y8Q7fzBMw4kewzDLKdZJbQj3tAlpmOwk+rZW01MNnY1VK3hyAJzxao46VmV6Ct373mMkZe4Ivv0TMNU4MSApnM1T7gcTL94WphgoylADRzdBKyd9Wiaob0bCRn9cJ457j3mdxltvue4oGZrnT0y44GthIzlkWMemKrIwGtbXclYu1H7+GyYwdSR1ZufORE2EGF9lI8mWtj+JwJYpvUjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=DmVBFwGwy1dGHrPxItiOFciPsIHegPLaWxLQD3PiCdSA9s5nErT196Q/HqdoU5e5dGXC/uVNS5qdsyowzkuRxiSGZdZ6Xd8by0zjCv13Se1AqNxRoIV4bAJ4arULSaVR2jehLf2xjDentAxAnwX92jNElDMszaPbdwvZujZYxxU=
Received: from DM6PR02CA0128.namprd02.prod.outlook.com (2603:10b6:5:1b4::30)
 by MN2PR12MB4173.namprd12.prod.outlook.com (2603:10b6:208:1d8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 17:51:41 +0000
Received: from DS1PEPF0005344F.namprd04.prod.outlook.com
 (2603:10b6:5:1b4:cafe::99) by DM6PR02CA0128.outlook.office365.com
 (2603:10b6:5:1b4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:51:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS1PEPF0005344F.mail.protection.outlook.com (10.167.23.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:51:41 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:51:40 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Jameson Pair <jkpair@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amd/display: Add ASUS ROG Bulwark DG310 PCON to
 FreeSync allowlist
Date: Fri, 18 Dec 2026 12:51:09 -0500
Message-ID: <20261218175109.33329-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261112-dg310-pcon-vrr-v1-1-4888b7097218@gmail.com>
References: <20261112-dg310-pcon-vrr-v1-1-4888b7097218@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344F:EE_|MN2PR12MB4173:EE_
X-MS-Office365-Filtering-Correlation-Id: 80f194cf-15f0-432c-9b0a-08df5d2f92b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|56012099006|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info: Sjy/Vt4pSptZA1urFbQcW29X3iEbsSq5laZ7nmv9reU+Ffz5DCXCRMjD73fC7xdZ3ubclkTalwUkWqG5jKy8Y4znI3odf1V48I7W0u8Dwu/WWjtS1yRO6SilPsypV/ztmpNQF0zQyeep4rc+00jK6GCThz1RZg/6Wa7t//NjIkUPo2bDmOQm93c9M6VDGN+1OyAPWdTnqS6EIgLLbMxGQF1AXDJSADI0/VyCxkLJxM/fiPd6h22fzGR3ITZDYTzZbxHtTaagNWx1A5yrJ0P+i9+AEdcNMHMmXJHcl3bMD9I611/Ktwsw9aUEtttvhHcCWPAPQepwN2LEjsg1Vuxlh+GLlSWUGSewgPsIxAr4LPB+tWfoD96rl/L8TKiXgf8krH9AZgwhrbEcOLFh6LVAApSQCIdQSYmJoOPnDUQduIBrgrC+07eAmdytsSNI2nJn3SotOYqNRDrpvO2Q3nfJecTKsCgAiLuRQOjuG8PdQy8fpbs6s079+pEZ0211lfJgOBjVh+PMQEbm9IJMaAuscFx4SGnOY3iu5as5Px+8b0mG67ciC0NLdKil3k0zfzfZyJ38JJxrrFJ96VAbX1DLZ4511yycruwe0QBleugEYeMK2tgPSvBsNpsUEvjivpS4NAFaq3l4vGGhXLEpib8Qkuh2SFmb0zYbciWLd2V+jJzuuu5srPuciO4QWg0784Mtr50ew0JcOWkwIiFU8o4m0Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A3ngGcnPqf108Yx0mbeYiI4jQ3XJqXQpEZCoN/FFSScdmdKKA8g8jWb99VKdl6TInW1nJyoyXazVfVt9+3yXUY7J3ZMlaUA7MP0vkBY6zJjhRUuMA7YjYN3CrKCAc3pMDSAzY6pjkk3aKixyEBr3O5yO9r902G7ZBWGH3IuzPcGaNpvu/efUyYBYm1ZBw899VOqBrpMPZnJFGBrC31EKm74M40koUI5jk0GEp6w5eN8XjvKMUWFKxtO9kUgv2iJlCFs53TwH3NSSAxbBmI/poBmPGCLxpQowL/gS44Icu9sD23ubypjcfwENcIEK5obmzl51AkTBLuc7BlJlnkTx8WlfXEaO9RRCEWODMfZT/y1KLpV1LiCzB1zAj3MiMLX3lJkU9G506I27q7iNmVWcY9uWnWcuo4cv41/zQq+Ed3C9Mjj/g8i7HdLzl8H1YwfX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:51:41.4783 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80f194cf-15f0-432c-9b0a-08df5d2f92b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4173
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
