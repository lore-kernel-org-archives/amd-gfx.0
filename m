Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C776C606A32F
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 17:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4m/YmB//
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E7B310E717;
	Fri, 18 Dec 2026 17:47:10 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011022.outbound.protection.outlook.com [40.107.208.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB8F510E717
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:47:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDsY+TnJMiT8sgdJcO2A9DOrRrsaasqIq2yvu25Hsdy9aFZeDbsvqzQdcsDi70YnKWlMCLLYu6OOGSBiPcaePPcf1DfYAnuWlDoThMDeLT3was4H760tGX3zR5QShOjYe4M90lL9mXhB9EfBNpUaYp80+X0NyezO0OIJLrMpwvx3fwsmNblTiQoyH/HQNqBpNbwyUIQ25bOsQ5V6hdSv72F7139FEPjGgj1Ll7uxEn3LeepC4/ChV6uh09nPjU7suY0EhZYxEw1SPOopChGZEXSuT5hTTwJQYQpYmsbVNQShg4mv3Oy6MaB2Qnc/E1OI0giYFkcnG8AhagFlMMuBvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=i/h6PZ28XGwT9vQWAt2G2+ZdoLRTdGxHKsC7DmTKA2V5xVZO1v17YEbdazN3ZGivZxDV0HV9jl/BhQq931WX3S2VOCgoQbByOQ+KhHQJdErsJjdzRj/yR0zFLC3AGG7S0JcjZAdq3bsXk7z4LltQ+z+BBF0TqM+ZQo5BpV20dEfCaN36AbKW+3IV7jqP/0c6ND8vCxdOXVMaBOR32MU8KKmg8qrA6mzwlY+byxz9dvElP4t0YG8XTwptV8OsPeYUZ5AVpgdQ5EQGKpmxSAdfMWH2tD0PP4EctzMwUBsHEQNwQDNWLFwyZiJxTBBKTWS7Ujqe21Pcot9tqLLRR3qAfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W65oDT4WewAKC/T0AhNSEoxul3w79QIgDN5UMSzGcPk=;
 b=4m/YmB//2a0RucPcs2eLbTYxLwaRj0HOVDgGpwTGtN+nSRzZJoik6xSe1XIBQgYaDTDq82kjlffGt9eGXmBq7dB2s3nuNCm9FUWG4XjwfSVxzdiU7aj3OTTt1wbIBgnTdpDr76a1+EKrXRDhmk+HSZ0Fzz1kR46vhDvEQ3DN9HQ=
Received: from BY1P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59d::7)
 by PH7PR12MB6835.namprd12.prod.outlook.com (2603:10b6:510:1b5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 17:46:54 +0000
Received: from CO1PEPF00018863.namprd03.prod.outlook.com
 (2603:10b6:a03:59d:cafe::4a) by BY1P220CA0009.outlook.office365.com
 (2603:10b6:a03:59d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:46:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF00018863.mail.protection.outlook.com (10.167.249.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 17:46:53 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 11:46:52 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: Ziheng Wei <zihengw03@163.com>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amd/display: use kvfree() to free kvcalloc() DTN log
 buffer
Date: Fri, 18 Dec 2026 12:46:08 -0500
Message-ID: <20261218174608.33108-1-dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206080318.94419-1-zihengw03@163.com>
References: <20261206080318.94419-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018863:EE_|PH7PR12MB6835:EE_
X-MS-Office365-Filtering-Correlation-Id: 7bbb8a92-52e5-478a-b552-08df5d2ee737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|22082099003|18002099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: f06I8aMCNteQVC8XvzF9z0NXYznwkFH7u+E8VV+TBDCcdM4NHTykV3vWumJy1jo53LU8BQkxu1iezVvgl/t1GubCpPni3Jh4gaxLMcvYpZS7mSm9awq2TvTVi33EM8xq8076YutmKMX+80Mg14W29I5eQ//2CGC8Ghyjd1rG7lIyU7EHuQmbh3momAabzU1IA8/YMPqJvsU+u8PcfBTBgyQGW45ipGWTjRT7CVUZBkO3BhRXxAxecfWBcKV/ysnORcLKTFiW2eAe/gBb5A8fHT3AximxkLhHjymJOiv/zEzRQ2HcmKpmSGW6bJ/f8vtnagEd57f7nNfejS0UMT/JnuehSWEkwLX+iJ4zw8hy/0qlkIAgyF7y5yRd4Hr/kzyMprQw7rzQnXVAZbjQb6OOtRNUY7BWTwzwxGwaEjBEz0AcwQUGrnwvtL/NGHPmnfvp7YV6k+1LYlXtQ5PkfdjpBIytF65UKJhuWQ1tFB0W4JEijxQm2qv6atwD82DzYLJuNqkIWDt701J5OR6FSAP0Z4nfGKP96BOvr1elOHHlJAQthwmcihxh60ETV6COfd7y8f3zj6Ie3PtUdzqU7X7D1p1PF6/MvfjHRamLSHFhZylVeqpcVZlTrfzWnizlI77oucUdoFDP3cH0+jVFk53GaF8hhtidW0fRIsk2hAwIDrRC3H+M0pt86dLZD2Ehau0riURuqQ3prSCRbksa8i+GjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AvMElx3EWxjY50o/IEIiYyFIDqozJTPuaT2ZxpqusjxZI/Ow7JNgcjWzXqXRbOE3gIRVevZb7Nn787G6iJxgyULnKMqWGB8WDCKEb2lM/ahURsqY51K1A9sPHjDXWkU0yQwaFltYQ3nJNZRn3eqMueH/aZv2fN5ojBRM2OBMUUG1rUDIVQm6fngvCxGPTvICLH2Xzx4fHAzXfZI6O4PaX7FZcK42bmQFXTWqaKIs/mPGZshCKm4HPICmVrWwb5RrQhPyVr2fQmMPmbOSwqvAQHuEauFXU7RBMR5gxzTEVOaBVDyqhsU912bgfKzMoZ4p5iZ3Lslsn/rWFBTRaPah69PdpX7t7jI5YDgmJeMWq5GYqTstIQGr1doOx3zEbrXStD1undaR/3afNSSC0IOvl0QZIJngINKhNNvSoz8oTEFnW3V61Sxg5sCemp4RfkXt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:46:53.6570 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bbb8a92-52e5-478a-b552-08df5d2ee737
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018863.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6835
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
