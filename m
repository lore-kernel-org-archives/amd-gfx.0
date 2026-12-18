Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4762606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eLqo4oFm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 443FF10E7C4;
	Fri, 18 Dec 2026 17:48:35 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B037310E7C4
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:48:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NUWSz+aipOuGoKe+WiyASgzzQb2kmoHmsvvtqPZCvWZbd930kAhhLvSculgxYwR6mlUXivN7ggSl4Rjfb7FGhvMqo16GdDG0Vr6RyQQAeLydSpF8iDaNnmoiyQWVQavftqZATvei8ME11yglCMN6TGE2k50Qw3p7MHSSpPVPBwVaiLAAbLm6WEnlTJLjx2ns0joWHZ8ImJg3Q+FR/cQhmm9zB7MgSMf2LaEsPCk4hBMiu0o1r+8otlRxJ8Gnl+bOYC9Ao4CRacnb1NE/Uwf5xECVlSbbL/kYfOt31eGMKFInqeel6xydE6aj6vgOt6arAxYfcD+Ts8b9p9XVEyZPOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=M5a7+4l2bt52tFg6I0m6Pavb0F4RbGSEIdRZ45E9nLvBb+WO/CheFNBK8mUzcSjvsaMnK3xnv/a+/jaca8ceRQOwGknomyv6mvjrwLpL88IaoRWM5zkYE0gYDVabRtVKqqBfuZUKh4EwXXvZMekvfv3/JfajNA/4VSghi4m/18oIQaqaDodoGR7YO50c/Rl3sIyZIz5K6SmPtPku855Q6KtfLaeIViLj4qQ1MLRI5o9W3q4RMqOGfO2zHybSQ6IACyg18gsaB7UIMZSq1yMEXVT86zqcUDz6B/RDWf1gAjgLIExOuAEFblwYHEBz/YzQrsGjeed4bWdSosLqKlgFcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=cestc.cn smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=eLqo4oFmYcdDoLQXlUmw4BYrP56qqX9hUFZ/pR+yPrsrevLpBP5k1CM0TWSEg9uzl62qNxRTKam/u1ljP8nTpHaRKZYul5aCOurRUqrx2c9q3bU4FQdrT5W1ZXoHv+pFMEJdw53/mDeB9wqJMkFd3eCF5j6UzVAr+ywkIHiD2uc=
Received: from BYAPR21CA0010.namprd21.prod.outlook.com (2603:10b6:a03:114::20)
 by LV9PR12MB9781.namprd12.prod.outlook.com (2603:10b6:408:2f6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 17:48:25 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:a03:114:cafe::6a) by BYAPR21CA0010.outlook.office365.com
 (2603:10b6:a03:114::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Fri, 18
 Dec 2026 17:48:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:48:24 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:48:23 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Li Peng <pengli01@cestc.cn>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amd/display: drop unneeded semicolon
Date: Fri, 18 Dec 2026 12:48:14 -0500
Message-ID: <20261218174814.33185-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bde4f552-1309-4765-9338-2616043478eb@cestc.cn>
References: <bde4f552-1309-4765-9338-2616043478eb@cestc.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|LV9PR12MB9781:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ea4cd23-57ea-47dd-917a-08df5d2f1d4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: f1CojGr4rHJYtxjtbAC3lxw0tS3NhztynGd9JZbYdRxGSl/56EeAlAiqChbyxUX6D84l2XLPF/YgSfIx0+WQWHulVKK/2jiS0nPoW0zkq3UNyM6+fCaI4OHY5tHEzha5NDh5DngHQC9nXJog0+Jy9xaktxdEWh+Vd1udC+LBLKHpzTFZvovj0XBZQKYxl2Gqdut+3paTdrY2+1cHDYILzQ9NRF6EoIxMQOCDVInMjyA4mUkez0qbVyDmv8IHkn+c8hnZvF+zNSSdd2n9CbY2A9Nxs23pnvsuSTFG416BtZD/75xdpINzM21jn1EEdIX5833yVZIQjeCTblBHMcbW8lJww9+rz4QgzmYtMkYZyknPdsSZP8APxyWNKoxhdYmHP4CogkaYrhATqZ3M/ar03shGYJd+J4PvEH8cJdMHW2GCtahfXYRiY80u1Ad4oTHxAxBxzsQX9TCHfqVKubwcKn7i1Ay8lT6JKiBJXaYAFyBvr2SxeTUMdcb8TBUkq4zcE1ZVsHXCeWcbnPzF+EKsakBJv3vgKXzF0kRoTugRLNsesk2kjkgCQPPcp+ysGb91y1LVCdgu9BLIFbcqiaNgzQBuFKW0eHOERYUJgUEZR1T7ZNuYq9vhqWFwbBgBOSb1J7e7CFUumMlIivKHDt1HNhnzCiMcWZygX+XOLdcqpyvbZQCphwsAhNmvOnRQkxfay98ZYlTn7juY8AxHVTOdkg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oo4fDttLaaMqI2DI7+Dln+144TXOjpgNMWWcK1QJGkL6WIesyvcBtLSczPBrwdI2W+PSeoOb77xSPZNciVrE9FZKcU55Btd9rJg9i2X5hiMAdRXjvJtvZxBWzxzgDCqQKH5Y91kWcB+SZVRyPQwtvx/F4cxJQQCYUs52pEAgwmKVLzwk9gpbW4IfKdQ2bYga/QvpNACZdGiUXohf6kpHEha1bBtWNhxA/Fz8b7SGBicadl+9We8IL3BkT9w6xNwfuUVKX/5KiVKUGWk+mqa0swC3Ka/7yp9ygWasM1Gp+1fJ34KrMP1mENxHkc6aMSctISvr6Fj55Rea4NkwwIWKSbNqJchCyJQOvf8yMQToHoMnTdBSHd+UDg+CkZ/b/AF92ThMxutQYoy5fHWBEHSBA1gkc9VZBUmfrmeYdpbXZX0QTq5enL2aziekSfpzaXJP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:48:24.3994 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ea4cd23-57ea-47dd-917a-08df5d2f1d4d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9781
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
