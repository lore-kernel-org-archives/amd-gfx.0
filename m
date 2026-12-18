Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF91606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hkb4bL7X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 763CE10E77D;
	Fri, 18 Dec 2026 17:48:25 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010016.outbound.protection.outlook.com [52.101.56.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 616E010E77D
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:48:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wJUxcNxhOw3UiBI6diRN5yw6OR+6QK18EtwgBxWM027+TBjSJHeeuw6xsGx+LG0BeRMyOxhODNcpARzkRdMBJYUS/IjW3GJDS5cRGWadQslAmFKGYdTg4iqs2mHJerRT8phUbl8A4BdEXQ+UVxEElpcw2ovf66lhTisZHyfa8ENOJT0s+d9sZ2I+eyYx1k9qyEaB/rG1p/PDsnVT2sFhnyufGFKiJ3HwyFAHXvj364lSUXFsMvNvKQeqbMz60rkUS5w0NEfL1wyoejwvfCJ5lnXynphDxyVwIYwxFWE5+E8JLPlIfowDyZHcD183fT3z90j8L9fMSDbLh32d7f2Txw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=J8rXc1HjgsHJ2/c16RD43ldT70qRfsDFNoJvNHSLWS8E1ZJI/50qXD7/e4bnAoC9XTisfbKswLWvKeyfG2BVckldJjJdxZ6/e65I45IChhSSozWuSJnonDZ5S9ozvuBcgSNpYDNQvgjVGfs67fjUOzXhVWXwv1uOplxZy5PJK5hR9HmiudOiAYWogCFFiDYGe/lMO6OsgyzNbBldPn5OEpAZm6CurcYwNfn2GndmfyVLMWaOLr1qQloyBa46OTN9STByc2D3OREKoK17TP/RAhxS2+CNINoT6lobkDG09QmvgT+gQvZjvr9xHvqrVuMp1+zHYBtPjIK0JehAbNjlEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=igalia.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=Hkb4bL7Xkyu3WGD1973i8aqccldKQpQOpaGKbshXIZ1O5n1HohbRk5hPK8XKIsL8AA3dHN5mP9Dl7LoV24yiP0l4MqMSEDWbWGypv1w9FIbqalbjfEMX2fwJg5vtJbvaCqJnWc0wHwAyxyRLISK8xaLw2QmFaj1ZNotE63nnacY=
Received: from SJ0PR13CA0208.namprd13.prod.outlook.com (2603:10b6:a03:2c3::33)
 by PH8PR12MB7445.namprd12.prod.outlook.com (2603:10b6:510:217::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 17:48:14 +0000
Received: from MWH0EPF000DD30D.namprd05.prod.outlook.com
 (2603:10b6:a03:2c3:cafe::64) by SJ0PR13CA0208.outlook.office365.com
 (2603:10b6:a03:2c3::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 17:48:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MWH0EPF000DD30D.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:48:12 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:48:09 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: John Harrison <John.Harrison@Igalia.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/2] drm/amd/display: Fix null pointer deref during
 dm_test_i2c_xfer_no_ddc_pin
Date: Fri, 18 Dec 2026 12:47:29 -0500
Message-ID: <20261218174729.33158-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215205857.2548254-3-John.Harrison@Igalia.com>
References: <20261215205857.2548254-3-John.Harrison@Igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30D:EE_|PH8PR12MB7445:EE_
X-MS-Office365-Filtering-Correlation-Id: d9251827-466c-4261-5122-08df5d2f165c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 2TAZLMW1GDT1A4QQiK/uZurmNPI3RRgE5cPZAK8fHmW15+1FAXhEfyap/u9HIgTmOed4pDNYXMbyQ3KOHsWRcsMpsF2nGyqc4q/niXoO37Xlh6ou6tMRC/kAba8LRHWMn5IQAA+9J+RnH1DQR1vIl5mKDhyzYWGvLIgbVJ1DZj1kZ9a1eoO2GV2jruw+4sPQ1lMSyLz17KW1tLrtkUg1Yh0rE44oOo9n8lH516EANmoiBH92GU2LJVFlMc3+9kGYM2rkhD6wvO6s8NJTMtJgoCaHY3SqHqFEzVbp6m59iNdqz1kkxcgeKiA/axRpwC26GVgAusV56687WUFLTxZ27wLt5uvSr7D3k5evE1rfy7vrrj7pqnziTe9SvIpP4KJcJOFl5hNSz8lhod5V0IsEYcpI5kf7rzgP3xmVM6NmTEe0gtmjy2k6seIm2IKNHDcTJRGCV/SHWT2pW8HR1K63wtPaZnoF44vlyQHaOkzTUjQVMJ6KpIGKrnX7sgIaWLw1xI2xmVfPmRR3pcirIV9XFxVFi5S7budmSGtzGwJTnZe5KSg7tpILICTi7YFRuXr5HQYf/ZeihqCK58T7q/SbFP6Kuzsf4VCseDPcTH1Y1RkUPPDvDxtuIk67gMglVwsdWsWdxMFIdiw4P6FJNCm/W8fTHaCbxgBXGnUoSw0dxirsaDIv0LKtAb21xn37o9f8JaS66rppH+j+a/tNPGTOyA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iNt3JAE0Lljz6DNmh4q+qLz532HbbwntKSPTGg+A+4MDJTWfB88UUgNebHuJOV9Ge+/OF9owrVcU0wpyHxRew+b2VyKypochOwJHxEY6qCuvcV/fZIq7bwlTFNMXRbD33ihSaBaMiqoC1b08kBfIAS5TStr5MPAslQZOJqnr+foEIjE1ziPVBgNMBk7QN5gQrXeSmmhy2E7ESNIAmqOEwjvJXHJ0AZsJ1ESRiuFvLAnzoiP5/nO0K8EQ8JmCGjd73SEP3eWV4JPYHpOubFlkWfONyXYiN72M6tmvHChMa0UZ781n0M0CBMD2Tp79MhQ9UhxyaAtVr6VBu2tOvJ4J5vLvAyD363KM1OB9YrCx3Hzh5hJj+mjxJEXwX/9VqRQT1LzLmmqSgX5a1z+Zwfr9h29anZoluo+oiShl9GOiVNKEhVAg2pqglVHNodjTnCJA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:48:12.7530 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9251827-466c-4261-5122-08df5d2f165c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7445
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
