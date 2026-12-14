Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC441606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5bDRLkkW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8047010F7BC;
	Mon, 14 Dec 2026 16:10:17 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012071.outbound.protection.outlook.com
 [40.107.200.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5722410F797
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jsLLgttNOT6TvAinSWzQYV+JkwXJ571gqUCj/rMeF6tOXVFGGjQTDEnKw58Wm3KFh4NKPL0JtXIvkMaiPFEEzEHIX7zuXHVuGgfp8KY+YABxHt1+POJo8jfttSX0s0HC15ZloP8SmX7OnkkfKtVkKQwItL71U92MfnZKgefoIQFiUblEI/J75YBxg8tZ5J/EkqVvW8fgapQt7xUFMSwH/kp3BSoI+fse1BceerNWffbBH6yfxM0UNwBd70xTDNJCaWPh/TGeyVAMgmdDLXQmXFho9CDEqBZf4U0IrLeSLtBSGYvXf1nyY2Re6DNqzeJXsUUHYZ0GZ0WWm2JYZoRojA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NdkmCO5gNo3CnpMUehTGML8pNm5pUWsAo88fqwvDNn8=;
 b=IuFAFxsN1wRBnv9UCLCAr7HiZXgP0/+PeiIrcvK8b0S5mN2j2eKIZKfEzZDWIN+0EUWnwNmWbLGlchHgtntRitsmwfl5tWVgcyw0FHKAK9nBXK8LNZUoyemv+mA7nKe38pwh5mrM30B3qLjdzEfDnIkcYJoSjeVzxi46weVPGem5ZM6K6WtpCtwp2mSqPYvIlBSBUx2kkicjXwptqteiTuPvW7SKn9KgupK71CK5/QZ09rT21eryl5pWRSdVQJfvXjjpoHV7tRSXGcpb90sOe+ZNNHUyxaIg/FMvVPOJIlnuyanMETxadwGwUiOyJIZtZqCBOfO1X4LM4S7xXI7B4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NdkmCO5gNo3CnpMUehTGML8pNm5pUWsAo88fqwvDNn8=;
 b=5bDRLkkWHTc4aeJNG47nf2Nh8hQsWIZdnu9TMNjWjm88rIlLTdF6bjqBJbVlWeT+84PP+dP1Ci69Y/yJ6ao8HGyBsMRO9Kw1Os7emZOdzUxiSBYE09GOQUdyWV7kh4nTEEwuBijaIRQgpZiNKLPuLeyrjOfsw7hnfCZzwmlyB2E=
Received: from BY5PR03CA0020.namprd03.prod.outlook.com (2603:10b6:a03:1e0::30)
 by DS2PR12MB759364.namprd12.prod.outlook.com (2603:10b6:8:403::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 16:10:08 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::f) by BY5PR03CA0020.outlook.office365.com
 (2603:10b6:a03:1e0::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:10:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:10:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:58 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:57 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6/7] drm/amdgpu/sdma7.1: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:48 -0500
Message-ID: <20261214160949.11959-6-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|DS2PR12MB759364:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ddbb94f-d589-437a-edb3-08df59fcb882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: xeB16XglYreN5qLTsdfujtFkEQG8Fu14hiMX0YGoO66FotU36RdTPs58ZXI1jADBTStMFWLajowOvWtrX88PiBFZBfh/HjGQflLKnfBNmVor0N9G1NVET83oUNpMTQs8BPOSLg/i71hSbSeeCO7vja3idHDoe7cVctNPy7Q2Qp2KyChABf7RIXwxQ5IA0SqnZCnjJoPPVMVF920gREJwf4o+5wpsldjL7TWvfk7eOuZPbRx0qtjsGjfhYHUlaE79Q1utthuT1WgSSkoYaKelQ1/O5gf9jmIO96OUMSOP3MV/dbYrlYkh/lz9TuMtITtn1hUE+BcRWZKVL/2H75oRzKoQ6+GVcpjzayODuDVigH6/RlILWh4kcUalcVgxTGj0OlQHGtD1UkVzS0HC0uMDBB67H9WZCuqQDCtX/PuN0SN6vDCk1yMadbDsMhGroJDBvQwYvd3sHwmB4mJe7RXmSVrE+IXhDnUoRRyLQ5zK/6ZItzjCuAGTtHG+yQVjc2lNrnhBUtQgbT+GYmnWa6ryJo/pYuQZDHpbnZcK1a4OQvcrPOAqG4YZrf37Ld4TpFnMfour2WRSES5pMcuAHiUsbA1CEmFn4kWoBRCHDqPK9Bze/nTyimgjRsHKE5F5VTEwY+YXGkxBLddmICZpSq9kHiv8sBlT0cAn9PulzNgjnGfcjqlKW15GNKXK+0DDgtwLPHTGh7snXbrLxgQknIP32Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: szI1QdHoICdrsRKQ/lj1NmgRXiM0VK69gtD59nWkTWMnAxiy1IS1aHwNj0S5jodNW3P/6Ka6nycTQTQsEW9jADoKIJFVcNtT3S+3ykOactvefzve9+9dLyyTjM+GPtb6id+nQ+++R9GwBxYax/5uolRqsQO6z8Mn5bznSlNVacSi66jYxvLe8jRbehM2x9dN/2gau6gbaRJGy2bUinfLcwysC5H1vJNwcX00mOdvz2GcSuPZoAfkQOerNHaRVYAPxvMxT9pTZ2mN6tONtUKUrGwqH6bfoXQ3stHmRF18y7mkHgUDVc6E5wOrew4RRKod3pYWx+rRxknNHnAjz+G4KP3ER+8tCw/umMtzTA3qD5DcNfUiaO0SfLgFpO7mG06MdKnaWM2LbzjZmeU31WH4+wrcmhfyq8Hflx21xY3gqLn7ytobZrCZSh8S7fcGSVUm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:10:07.1322 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ddbb94f-d589-437a-edb3-08df59fcb882
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB759364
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
index 73c60d928fa85..ed2928b26a0ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
@@ -860,6 +860,7 @@ static int sdma_v7_1_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v12_1_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_queuen_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_SDMA_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -878,8 +879,9 @@ static int sdma_v7_1_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_queuen_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_queuen_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_queuen_ib_cntl = RREG32_SOC15_IP(GC, sdma_v7_1_get_reg_offset(adev, 0,
-							regSDMA0_SDMA_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_SDMA_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_SDMA_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_queuen_ib_cntl = tmp;
 
 	m->sdmax_queuen_doorbell_offset =
 		prop->doorbell_index << SDMA0_SDMA_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

