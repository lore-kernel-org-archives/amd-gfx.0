Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9335606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 21:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nJJdTwAC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53A7110EABE;
	Thu, 17 Dec 2026 21:45:57 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011004.outbound.protection.outlook.com [40.107.208.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7C9510EABE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 21:45:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R58ZURiH7kUgUklb66AbMu6d6Ae39+IiH/HkIVdnaHvtIC/x5fBxI1+Yk0txyufC9qE3v9oj2IpkVNkS++mPRhMt/G6vk6GD1RsyJmzBN++PRyNmrR+3IeYIL7EQbsms7BpEhOjKztV5m7xGBS5EgSI1kwjMFz+XldvgIQiNFzPiHA9BpXoeCn0ChSpx2N/ziMYop4HCzTiS16+OW11J0R3dj6Gcac7SrG9OBJSAcPNIHjaS1KQHaw/eRdKBM2Vd/mtS4z6XgtC9aU59OCGC8lg/kvn1iXKpJYqs361aJcpFavlObj3Muy5p9gEXwoLL1OH0YQxVRxQX5da5Z0sL7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qbaqKk4R7ZAmWMh5vK52Fndj44IKWBmib4fKphSiQg4=;
 b=aWrGJBtWmYIbG4aVROhv+7E6VZL9w9BXzdYmQGNL5aumBmoufiolz6fLCYCkNI9q9CEc1Eok9YSgAdzdqrHLTJ0ukcIohPbWrTgfaZEI1fy92/lyaTpaVFOY+zZ7DkYY4FC37c7btToQ+lxU+oYbs/hrurdEgFML108BL9BxokTJSPNT5ZCWVQwaRaCEZA7U3xAffGP8purU8/DZwcM6eJEWjzu4EjwPLCAueTRO0WihHn+0qAERMvb+a+xepTk7jcrmh/ZdoN7MAJZghzkwzffW6pR23t6DeuJTAY4sd2gmelF6I9H5tu3iqONmhNQvgnnZobUFH/e/1R1cx+SMzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qbaqKk4R7ZAmWMh5vK52Fndj44IKWBmib4fKphSiQg4=;
 b=nJJdTwACb7SpwIG05eRm+JWRadfiHjg6mHi3uCxfN0NTB8gFRXxUR4RuzAhvhAqyDnKUUPfSganTXTEKqOD2DP2qw9GDMgNtVhHWF+YVffHLcSOdZ7n5jBctHOpJ+OcPab0TQ4tgVclerDkw3qS7FsqiVExCw1MHyebpAainV3A=
Received: from DS7P220CA0079.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::11) by
 DM4PR12MB7599.namprd12.prod.outlook.com (2603:10b6:8:109::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.16; Thu, 17 Dec 2026 21:45:46 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:8:259:cafe::95) by DS7P220CA0079.outlook.office365.com
 (2603:10b6:8:259::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:45:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:45:45 +0000
Received: from Philip-Dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:45:44 -0600
From: Philip Yang <Philip.Yang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Felix.Kuehling@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <Mukul.Joshi@amd.com>
CC: Philip Yang <Philip.Yang@amd.com>
Subject: [PATCH] drm/amdgpu: Check UALink firmware status on remote command
 timeout
Date: Thu, 17 Dec 2026 16:45:33 -0500
Message-ID: <20261217214533.3328659-1-Philip.Yang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|DM4PR12MB7599:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cf700ac-932f-4c97-daf0-08df5c871b4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 1ircQ/FJR0y7vqbz4Sn9fDTWw0KutCK/JzIUleEXqThYyy0fl1guEQi95qpKZeU2vWMDOTYYrn9J7BWMBBvdi6u5JBOjFrjGByzhubPQEhMvfIq9P3Y9aU2E/QITbWFbchYynupRXnuiv0gJZmXp0r50zCF15r0GZhCREP+Q0gVgNudT7aTCk75rNL90AduVYCnrEQnFEFgIHv67ST6tcluzR1lL4U0u3jAiL83RhofE7vb2ZCZWjtMSb6e+Mu48fCSfPOUMp+Z8ZJCVYj1zkvN2F9TEsOgtZV/Lx+CCa9opzfhW1tcZBgVu0OTDiJRUTfbPBMU89E44ed6AHQLnH1QIP7OKC7DOlBFSZyQ33st0MxqGsS2RFQ8OUzpzIIzA9faCl7fSHFU4Zopyx1dU5pt5wSIG7om9mvlKteRYYCH9NcKGX02v8bWxah0jz4Pox2+1g7CazVeCJlJu956nXMXDNy4SITJthBqaBtkRFExFvMwcRO/U5vxyqY+HdIYEPBSQLAw3VTHTLt+NVeemF9iyPP5wuFslGeQWp1HAd55YwAZ7HV5ttqXJKSpPxAUVlzMMvdkMqsgydR50flL44ZCr0VzS7TsVEWWzbcc/85CXdeqexHCGYJwjM9f7rOF+ULeLUhF83LpbdLaSovTEJiP1SAkSSTZPEmvMGW+EKm1rCJT3+9wcB6FKrN5GbUXmZwimL5zSa8FOG2FP5/GRUA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ATfxywfixlzTmZQDVdSIsxctzsLvdJEriCVYThbKkKZMEH/S2qbAUfP2x/JtFH3Zmq7xn/RL3VC9a+ZyB3ICp1sspN7x6rvsAviJtIIR5kbNbWm62m8D0Iw6TJUV0RAOHX0y+DNQ9tMUxyb7Ddgldg8lPTjksPDr+CYYUCPFHNRXnz8cz5YOvejZ8A3VMxa/suPls68r4ZAZ5Wc/htxmw9j6ztJpqZ6sqT/ssGxyGQed7pFmmNjCNEbyv/6O//TD9HP4SuBrZGBrhXJZP9Z3LNznE+afnJ5GqPasaLi09YTTvJBcxw8XdX1n+QM7pS9itAIXuhWYixMOvbbvEudD3r6xC3YtKKoZAFVLXACLNA5Yz6P3iwBgbkZoPDY3sdiibM+yqYiY9Fmi/KDnRLtA2RzcmP2zNb0Dnw/lguW4RhU1NVOiTWhkJeucWBx1Bapd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:45:45.7314 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cf700ac-932f-4c97-daf0-08df5c871b4b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7599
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

When the PMI command/interrupt FIFO overflows, nHT firmware writes the
error code to the writeback status field. It cannot update the writeback
data field because it cannot retrieve the command sequence number.
The driver therefore times out waiting for the sequence number without
checking the status field or reporting the overflow.

Check and report the firmware error status even when the remote
command times out. Clear the writeback status before submitting each
command to avoid reporting stale errors.

Preserve the -ETIME return value on timeout so that the driver does
not advance the ring write pointer.

Signed-off-by: Philip Yang <Philip.Yang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 33 +++++++++++++---------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 2e01f27a5c25e..fd25569962323 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -5492,43 +5492,47 @@ static void amdgpu_ualink_remote_error(struct amdgpu_device *adev, u32 status)
  *         -ETIME on timeout
  *         -ECOMM on firmware return error status
  */
-static long amdgpu_ualink_remote_wait_timeout(struct amdgpu_device *adev,
-					      u32 remote_accel_id,
-					      struct amdgpu_ualink_wb *wb_cpu,
-					      u32 seq)
+static int amdgpu_ualink_remote_wait_timeout(struct amdgpu_device *adev,
+					     u32 remote_accel_id,
+					     struct amdgpu_ualink_wb *wb_cpu,
+					     u32 seq)
 {
 	/* 2 seconds timeout, long enough for FW to reply */
 	ktime_t timeout = ktime_add_us(ktime_get(), 2 * USEC_PER_SEC);
 	u32 status, data;
 	u64 rptr;
+	int r = 0;
 
 	while (true) {
 		data = READ_ONCE(wb_cpu->data);
-		if (data >= seq) {
-			status = READ_ONCE(wb_cpu->status);
-			rptr = READ_ONCE(wb_cpu->rptr);
+		if (data >= seq)
 			break;
-		}
 
 		if (ktime_after(ktime_get(), timeout)) {
 			dev_dbg(adev->dev, "remote %d wait timeout\n", remote_accel_id);
-			return -ETIME;
+			r = -ETIME;
+			break;
 		}
 
 		usleep_range(10, 50);
 	}
 
+	status = READ_ONCE(wb_cpu->status);
+	rptr = READ_ONCE(wb_cpu->rptr);
+
 	if (status) {
 		dev_dbg(adev->dev, "remote %u status 0x%x wb data 0x%x seq 0x%x rptr 0x%llx\n",
 			remote_accel_id, status, data, seq, rptr);
 
 		amdgpu_ualink_remote_error(adev, status);
-		return -ECOMM;
+		if (!r)
+			r = -ECOMM;
+	} else if (!r) {
+		dev_dbg(adev->dev, "remote %u succeed seq 0x%x wb data 0x%x rptr 0x%llx\n",
+			remote_accel_id, seq, data, rptr);
 	}
 
-	dev_dbg(adev->dev, "remote %u succeed seq 0x%x wb data 0x%x rptr 0x%llx\n",
-		remote_accel_id, seq, data, rptr);
-	return 0;
+	return r;
 }
 
 #define AMDGPU_UALINK_REMOTE_OP_TLB_INV		0x1
@@ -5731,6 +5735,9 @@ static int amdgpu_ualink_send_command(struct amdgpu_device *adev,
 	/* remote command packet */
 	emit_func(&src_cpu, seq, dw0, dw1, dw2, dw3);
 
+	/* Clear any stale error status from the previous command. */
+	WRITE_ONCE(wb_cpu->status, 0);
+
 	/* wptr value */
 	*src_cpu++ = lower_32_bits(ring->wptr + 1);
 	*src_cpu++ = upper_32_bits(ring->wptr + 1);
-- 
2.50.1

