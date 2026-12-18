Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB79606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uvwSJgGd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDC4810E3EF;
	Fri, 18 Dec 2026 17:49:13 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A697D10E3EF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fwHzrzuvTYw6lK3RFM05yBUvvlBs6XXr7S6LTf/hBtC4796jM9tbZJRAbB91AsxEhNNudlWhCQfq2hPTPdTVUQZqVjIgvSS2Dg5+2aBPNDAnS23/aFzDimMGcSBkIy5BL7F2mcg+v6WDZIJcN52XSv9P0p5wZ46k3/6MkcjG/OBzQC1gpZTIKCujHuGCablFsKuWqrmULo6O0FNLBfK5jihPU7DS4F9F4BPx7KwcwVXO9Wh6xcdni/bptrzyXZxoqo53QrvlM35fx5Qz0rmiis7Eb4FoDkgynUf8NYbcUg/I4Qlzm7Yb1Zu8I+BCA4WDQ18wmlW5gm/NmmXrgy4ZRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=EDep8JM+xliJ4MuQUL0tx25g/R2IwEd8lyu/s31YO3RkSRcmMO45m/ESZuPmUYq7av+heNm2/IxMprIwvn77r3gqVUk2FpUnOWSxPOcR2pKwVAsLwNWnBVmiJOgrvIkdORujsDKGyHuTYwpk2HP/2UBWsVjjgBfdIRvQ9UGEplul8YSvbdDlcU4AAh68PoT9Eg861EPJUOAMjPzSDiuIx4kOYvS8bQWY2cw6/oNL5GOPmZxF80JkFSuXDdqwF1k0+6ZfNX3Ciu/V51nMX7kX1q8pF5MdnplE0DvGYwU6KbQGn/giuBO2j+ar487r1nRRa/J/mL5yMT8rSP1wPXgYBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.dev smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=uvwSJgGdOC3rSRkR7pfp7uAuIBOQd48B8v5v+csNA2w7/Qgjuu82ESecEv3MdWjU1ZiJnK+AZIEQSy4hoAYKU4itFP3R9QthMZvgFPs7A9fa/FArO9ZN147Bac5LNOer4BOjIZj95pJtJM70f1xpd048llt7MdZIK7cQM0q471U=
Received: from DSSP222CA0007.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:3d4::7) by
 CH4PR12MB093331.namprd12.prod.outlook.com (2603:10b6:610:507::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 17:49:05 +0000
Received: from DS1PEPF0005344D.namprd04.prod.outlook.com
 (2603:10b6:8:3d4:cafe::27) by DSSP222CA0007.outlook.office365.com
 (2603:10b6:8:3d4::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:49:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS1PEPF0005344D.mail.protection.outlook.com (10.167.23.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:49:02 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:49:02 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Matthew Schwartz <matthew.schwartz@linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH 1/2] drm/amd/display: Rebuild the VRR vtotal limits on a
 modeset
Date: Fri, 18 Dec 2026 12:48:29 -0500
Message-ID: <20261218174829.33209-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126053606.12286-2-matthew.schwartz@linux.dev>
References: <20261126053606.12286-2-matthew.schwartz@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344D:EE_|CH4PR12MB093331:EE_
X-MS-Office365-Filtering-Correlation-Id: 506b85bd-4399-48d7-dc35-08df5d2f342d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|56012099006|11063799006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: ht1BEscA5wlRdqQH2po2uGYxfPXXJMsXHeGduQe8xFsIKmZGDPsC3n8Pgv1M9EqrDXGR9YI7auAyHguhglTqqfhp+fT/+0DRDGmRcW3Fa0HwvHS8gGskCuCvLtUtMhB2VoabuQdoUlpYhf37pSepKkfXQaQZSV4RQMKw2wXHDqChm3ov609Wi4Cx89GYxYdqplXSwIDcCfUUNNA01wFZhsRI5NPsr6gHs5KEAxQxEswEjPhEaTtGBnQtXDGi7aoo1Umo9gbIWGHdyugxtt4btiJuSpB+e+vtcAluNJR5dUft+WlAPCE+BSsCVWJvqeeSLCkAD8v3oKd48M57pVbP5dTFD/qyWLYP9M43MD8VVvgi5UGkfJXwmAFvACJnMV+XsygrncaUSgoILQlWyQB/9gq8qf7uOXLVSJU4fR/H/daWHjIFpZ06Qn4UFM7TeWGxr/3bOEYO0oBRnW+W6wAsj7BmJGQ8z5ueEYmcCF3dlwW9+rxln1jq7n3C3n59YCvnKd/x/fvHulmnDa2v8qXkefmUKCLD7Xo5foz6hkTku8ReSIK8om6q256f03dxVu09d8mIQnZCpntX+6oSaSqDn+R+d/AQt+dodg/1ak2BK1hRunX2Kb/H2D8m5y/3RMDvJ/tLEQIDlrXz5W4j1d6EvzsZ4gQSc3zdrampuMEAVHkSd7OnIxS6YVNSkqn21vGDgLboaG37wqS3B46WjsO/kQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DHpCOslqW2rIR72MXgu41qQ95PnC3nU6Wjq3Ywwm/PcyQvbnSM4AQgnGHjX1uhjk+54f6C4LrA/J8k6o4VRGtxuJa9b1UeXFQ75CY697pFZvQh0j14e7Si271ZXUS8lmNP4vwPtI//+FCbCpMy5Ox2hsdo8paI2gPMSKZ0A/TMOTLKxphuwBYVrTDVJI40CYzhT18YS3G7D+B6jfoR8zOmZgCsVa4DkZDh+z1JeDnP+L5059VB0pzonaidwn9yRQjc4NKox/J4U/jgwzSlLeq19Wn/VFjUMTd4H8OwnifngaT63bwuuO5UFtltZjBRCIbtamEWc/PmgIQk9lyZfEpYQd+y0BZjKdBCa4U6Yb4G5m8SVECcjjw8En3DSteCDggCsDYNLF9MiWiSJTYiYMd/EJRxVeZd9MJ+j1b3qcwL8XjTGiOoLW9Ja3tIK8Xu9i
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:49:02.8612 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 506b85bd-4399-48d7-dc35-08df5d2f342d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB093331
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
