Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4B9606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t+RolL7N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EE1110E8DD;
	Mon,  7 Dec 2026 10:22:00 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010065.outbound.protection.outlook.com
 [40.93.198.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBB8010F183
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:21:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkwTZQ+fHhagY5gdIPVK8S7ongqkh+n2vruYAZzwKyyjD8vE3NOae4ELxbH8rPTXlH9VIhVozGFvqYdC7pT0Z5DKhBYAB25psrwKoVZ9qJKiZuNl0UTYy/jR+vW67mOLU7xZC5DETugHq6qqYe9xLNLfU3fefknhbNh6tcdQkFYR2nhkHEltX70E65kK8mv5PunkJD5h+n1tJPMFTvQn3hFO2n1NMGNPRBadB7LIG/ylpFUkO59jGpZNlUCKWoLKp0Lz9Ldn0Y8AAFCoBwBmH3mGC8RZ+nr7DktNHW1YgBnoS37PYngOYae1DsvfufNBxJcrGGzR4IQkqVsDIIi2Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R53RzNZ7OjomFK6rbFon2+ZfIpboijyZoP0DDblTopo=;
 b=D1ipq5v1pLFa3nopvI2H8AlG1gvFl2blGrlVzGKg7nhC6cJcygDNGTCrSNRpaRoqjlr4dLiZdVUyAM5Bzg2fa0CkiCG2Py2U6QnVoMP32lb2IRq+ksZoie+RG9+5vTrweabdDSVwBg8em/bQFZBDFeORYOnbQ3XEG1nZ2plS9HZ5kVrSVwHbXth8HT38zQlKhHZrcQV6pcPD+OPwS0TTp7DGeF2sx3CxUKJB6hYaS59FE6yuby6LHbzBj5DysgcJUSwJF1bZg6GpBQPjnYvEeLynYQKrQG7QCRT9y0jmv/UeEYYRWCfloKPW+yYAtxkSPOSkAq5JysWw27q0O6WiVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R53RzNZ7OjomFK6rbFon2+ZfIpboijyZoP0DDblTopo=;
 b=t+RolL7NKXDLz46Rp/T/RjNxXYybnhN5qY/31psKoxvApFRJkOh0QTEldbZERi4nqU4/z03+L6KkbiPLXFuoBe1g6HOX7MEoodbJVXzLPbTotfMBDo97/PdxWUKdkoTjkVmfHY56awyfkyCuF1PPdgz65HOPZMCBDbIQRns/5dk=
Received: from CH0PR04CA0050.namprd04.prod.outlook.com (2603:10b6:610:77::25)
 by PH0PR12MB8030.namprd12.prod.outlook.com (2603:10b6:510:28d::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 10:21:37 +0000
Received: from CH7PEPF0000001A.namprd21.prod.outlook.com
 (2603:10b6:610:77:cafe::39) by CH0PR04CA0050.outlook.office365.com
 (2603:10b6:610:77::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:21:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001A.mail.protection.outlook.com (10.167.244.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 10:21:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:37 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:21:37 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:21:36 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 34/69] drm/amd/sriov: add a force_switch_vf_idx
 debugfs file
Date: Mon, 7 Dec 2026 18:21:30 +0800
Message-ID: <75d14ca45c12ad45061140e886ca27a90d182202.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001A:EE_|PH0PR12MB8030:EE_
X-MS-Office365-Filtering-Correlation-Id: 665304c7-51f1-4d2e-1146-08df544be097
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|82310400026|376014|1800799024|261026121527099003|261021130227099003|261026135527099003|261021133027099003|261022113327099003|261021135927099003|261026140227099003|261021121427099003|56012099006|261009223027099003|261102123227099003|10067099003|261022105027099003|261022115727099003|261022075727099003|261028144727099003|261026130827099003|261021123027099003|5023799004|11063799006|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: STVMsGxmJC81ORi7YAJL4Pj02Qh1+XVreqZ20Jwr9PJQ8h04qtNNucCca0WSnup/Tz0FGLYwAGLDOyFIjwPsAqCak4C5/sIPeF55BEEjsIq7N1q2ANy4Hln7NImP642B2oUG/7w8OiHfPu1xJLebsOXERXOX2EIt5y+E9u9ZfEt2rNGuxsFgbJu7CO0Lx9dRILk6+YDJtTxNECEJYZP9D3yDau80bMoOJf27hEbQ1mCEdzchWhjjplxGwRXRrx2LeurtVCE2ag4n3EkwTorWSaxWLLoKpMU6F8OfmzJ0YxO3W3dfd57xJ1Tp37x8FTOn8RT1Nnbvmw/80FkHR6Q+vljvuD2w8ZS19+alnQDDiA41V6LTIFHFRKQBVEVaeR6nacVQ5htyFjOc1Uu+krTxO/J3CNnFPMgYL1V39sKGFq+/8rdRFFFANhR+JJ/f2aty3MAJ0mVLsXIr1LIAf/uCiN8+fBbbXTUw6zBWdwUDVKC1vDenAJwZmUOfE1e/vKnJjf+k7F4CvOyWqKK6DsZyVig/lOVZPmMINxpTYKV4ufl6DYlZwfONvOU2w80SQb78o6NVVeCIkZe6/hj+ah9qlrnuOijgvS4BqcHEztcvyp/cJk1w6nCgV9sEjyh0byfoCVNfSRHeKVGyTPNH9aDBWuKmN/pIaQYEetbWnv6fSnxAyycfB/rvWNIOkdokn7aznoEWhLa/mENR9PfM2tIRXQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(1800799024)(261026121527099003)(261021130227099003)(261026135527099003)(261021133027099003)(261022113327099003)(261021135927099003)(261026140227099003)(261021121427099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003)(261022105027099003)(261022115727099003)(261022075727099003)(261028144727099003)(261026130827099003)(261021123027099003)(5023799004)(11063799006)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2o/MltnpgwB+K5dh0FwxHjya8GvEFSpJjioARWIusIHC6ubFJtI4egwN2XvladXjK21v9IGNWb3wNOOs8khElRHR4r7NtL14Pjf5Rv+nhKauDzcYHjE32lOCamg7YSifLokRO/OU/IxtFcMTlRZQVUb6RE438xzBPmc6FdumjAxZiyI1a2DFXdSoIYawXhlG6Hz6aeDaBegtIOOc42K1GvSlRUXPtx7W5QZnWOLjJ/KzrbTI4RmQEFcmlV8/yzEGSTmbioTO3hnwh/ylXFpiEEIi7JkG8O1Qmjl3hKBVmWnPwsm8kd/H9uLMv7IokB+fffmOvpJt7cuUPetK1aXOaM+DB2uLuBOyhG0+cYEZ6rkE7Lmhxlh3GJ3vBPmD0+YmU8SOxTbQHs9wxdTzdBUWlpkP4ZLWc5/l21sSFTAPzcenmRums8/JC7Q0rqmBW47m
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:21:37.6900 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 665304c7-51f1-4d2e-1146-08df544be097
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8030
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing a VF index stops WorldSwitch and loads that VF immediately.
Index 31 loads the PF. Other indexes outside the VF count return -EINVAL.

The debugfs file queues the event with sriov_sched_queue_event_and_wait(),
which sriov_sched_event.h declares but nothing defines. Add it, and have
sriov_sched_process_event() complete the waiter once the event has been
handled.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.c             |  1 +
 drivers/gpu/drm/amd/sriov/sriov.h             |  1 +
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 30 +++++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |  1 +
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 67 +++++++++++++++++++
 .../amd/sriov/sriov_sched_event_dispatch.c    |  8 +++
 .../amd/sriov/sriov_sched_event_handlers.c    | 42 ++++++++++++
 .../amd/sriov/sriov_sched_event_handlers.h    |  3 +
 8 files changed, 153 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.c b/drivers/gpu/drm/amd/sriov/sriov.c
index 4436d5696d22..dd5292ef76a1 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.c
+++ b/drivers/gpu/drm/amd/sriov/sriov.c
@@ -228,6 +228,7 @@ static int sriov_early_init(struct amdgpu_ip_block *ip_block)
 
 	sriov->adev = adev;
 	sriov->flags = SRIOV_FLAG_DISABLE_SELF_SWITCH;
+	sriov->force_switch_vf_idx = ~0U;
 	adev->sriov = sriov;
 
 	r = sriov_set_gfx_funcs(adev);
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 3acbf72deac4..3ecfe9f41b14 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -155,6 +155,7 @@ struct amdgpu_sriov {
 	bool mes_info_dump_enable;
 	bool disable_access_protection;
 	bool disable_psp_vf_gate;
+	unsigned int force_switch_vf_idx;
 	bool pci_vfs_enabled;
 	bool sw_init;
 	bool hw_init;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
index a84332a84b98..0c79b437e4e5 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_debugfs.c
@@ -112,6 +112,34 @@ static int sriov_disable_psp_vf_gate_set(void *data, u64 val)
 DEFINE_DEBUGFS_ATTRIBUTE(sriov_disable_psp_vf_gate_fops, NULL,
 			 sriov_disable_psp_vf_gate_set, "%llu\n");
 
+static int sriov_force_switch_vf_idx_set(void *data, u64 val)
+{
+	struct amdgpu_device *adev = data;
+	unsigned int vf_idx;
+	int r;
+
+	if (!adev->sriov)
+		return -ENODEV;
+	if (val >= adev->sriov->sched.num_vfs &&
+	    val != SRIOV_GPUIOV_PF_FUNC_ID)
+		return -EINVAL;
+
+	vf_idx = val;
+	r = sriov_sched_queue_event_and_wait(adev, vf_idx,
+					     SRIOV_EVENT_SCHED_FORCE_SWITCH_VF,
+					     SRIOV_GPUIOV_BLOCK_ALL, NULL);
+	if (r)
+		dev_warn(adev->dev,
+			 "SR-IOV force_switch_vf_idx %u failed r=%d\n",
+			 vf_idx, r);
+	else
+		dev_info(adev->dev, "SR-IOV force_switch_vf_idx %u\n", vf_idx);
+
+	return r;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sriov_force_switch_vf_idx_fops, NULL,
+			 sriov_force_switch_vf_idx_set, "%llu\n");
 void sriov_host_debugfs_init(struct amdgpu_device *adev)
 {
 	struct dentry *root;
@@ -130,4 +158,6 @@ void sriov_host_debugfs_init(struct amdgpu_device *adev)
 			    &sriov_disable_access_protection_fops);
 	debugfs_create_file("disable_psp_vf_gate", 0200, pf, adev,
 			    &sriov_disable_psp_vf_gate_fops);
+	debugfs_create_file("force_switch_vf_idx", 0200, pf, adev,
+			    &sriov_force_switch_vf_idx_fops);
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
index 7a45b4e69939..39c47c35bbdb 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_mailbox.h
@@ -46,6 +46,7 @@ enum sriov_sched_event_id {
 	SRIOV_EVENT_REQ_GPU_RESET,
 	SRIOV_EVENT_LOG_VF_ERROR,
 	SRIOV_EVENT_REQ_GPU_INIT_DATA,
+	SRIOV_EVENT_SCHED_FORCE_SWITCH_VF = 0xff02,
 };
 
 struct sriov_mailbox_vf_state {
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
index 63f3e32471f2..472992ad0a23 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event.c
@@ -57,6 +57,19 @@ sriov_sched_full_access_timeout_ms(struct amdgpu_device *adev)
 	return SRIOV_SCHED_EXCLUSIVE_TIMEOUT_MS_COMMON;
 }
 
+static void sriov_sched_complete_event_wait(
+	struct sriov_sched_event *event, int ret)
+{
+	if (!event || !event->wait)
+		return;
+
+	if (event->wait_ret)
+		*event->wait_ret = ret;
+	complete(event->wait);
+	event->wait = NULL;
+	event->wait_ret = NULL;
+}
+
 static int sriov_sched_sanitize_queue_event(struct amdgpu_device *adev,
 					    unsigned int vf_idx,
 					    enum sriov_sched_event_id id)
@@ -1194,6 +1207,7 @@ static void sriov_sched_process_event(struct amdgpu_device *adev)
 			stop = sriov_sched_process_one_event(adev, event);
 
 			if (stop == SRIOV_SCHED_EVENT_STOP_AND_RELEASE) {
+				sriov_sched_complete_event_wait(event, 0);
 				sched->processed_event_cnt++;
 				kfree(event);
 				spin_lock_irqsave(&sched->lock, flags);
@@ -1211,6 +1225,7 @@ static void sriov_sched_process_event(struct amdgpu_device *adev)
 				sched->invalid_event_cnt++;
 			else
 				sched->processed_event_cnt++;
+			sriov_sched_complete_event_wait(event, stop < 0 ? stop : 0);
 			kfree(event);
 		}
 
@@ -1224,6 +1239,9 @@ static void sriov_sched_process_event(struct amdgpu_device *adev)
 	if (sched->lock_world_switch)
 		return;
 
+	if (sriov_sched_vf_idx_valid(sched, adev->sriov->force_switch_vf_idx))
+		return;
+
 	if (!sched->logical_sched_fa_mask) {
 		sriov_sched_start_all(adev);
 	} else {
@@ -1346,6 +1364,55 @@ int sriov_sched_queue_event_ex(struct amdgpu_device *adev,
 	return 0;
 }
 
+int sriov_sched_queue_event_and_wait(
+	struct amdgpu_device *adev, unsigned int vf_idx,
+	enum sriov_sched_event_id id,
+	enum sriov_gpuiov_sched_block sched_block,
+	const u32 *data)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	DECLARE_COMPLETION_ONSTACK(done);
+	struct sriov_sched_event *event;
+	unsigned long flags;
+	int ret = 0;
+	int r;
+
+	r = sriov_sched_sanitize_queue_event(adev, vf_idx, id);
+	if (r)
+		return r;
+
+	event = kzalloc_obj(*event);
+	if (!event)
+		return -ENOMEM;
+
+	INIT_LIST_HEAD(&event->node);
+	event->idx_vf = vf_idx;
+	event->id = id;
+	event->sched_block = sched_block;
+	event->wait = &done;
+	event->wait_ret = &ret;
+	if (data)
+		memcpy(event->data, data, sizeof(event->data));
+
+	spin_lock_irqsave(&sched->lock, flags);
+	if (sched->queued_event_depth >= SRIOV_SCHED_EVENT_QUEUE_SIZE) {
+		spin_unlock_irqrestore(&sched->lock, flags);
+		kfree(event);
+		sched->dropped_event_cnt++;
+		return -EOVERFLOW;
+	}
+	list_add_tail(&event->node, &sched->event_queue);
+	sched->queued_event_depth++;
+	if (sched->event_enabled)
+		queue_work(sched->event_wq, &sched->work);
+	spin_unlock_irqrestore(&sched->lock, flags);
+
+	sched->queued_event_cnt++;
+	wait_for_completion(&done);
+
+	return ret;
+}
+
 void sriov_sched_event_queue_init(struct amdgpu_device *adev)
 {
 	struct sriov_sched *sched = &adev->sriov->sched;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
index 6db7832632fa..6e66d312ba2e 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
@@ -64,6 +64,12 @@ sriov_event_desc_req_gpu_init_data =
 	SRIOV_EVENT_DESC("REQ_GPU_INIT_DATA",
 			 SRIOV_SCHED_EVENT_PRIO_4, true,
 			 sriov_sched_event_req_gpu_init_data);
+
+static const struct sriov_sched_event_desc sriov_event_desc_sched_force_switch_vf =
+	SRIOV_EVENT_DESC("FORCE_SWITCH_VF",
+			 SRIOV_SCHED_EVENT_PRIO_3, false,
+			 sriov_sched_event_force_switch_vf);
+
 const struct sriov_sched_event_desc *
 sriov_sched_event_get_desc(enum sriov_sched_event_id id)
 {
@@ -80,6 +86,8 @@ sriov_sched_event_get_desc(enum sriov_sched_event_id id)
 		return &sriov_event_desc_req_gpu_reset;
 	case SRIOV_EVENT_REQ_GPU_INIT_DATA:
 		return &sriov_event_desc_req_gpu_init_data;
+	case SRIOV_EVENT_SCHED_FORCE_SWITCH_VF:
+		return &sriov_event_desc_sched_force_switch_vf;
 	default:
 		return NULL;
 	}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
index 2f2bfded4989..903a65f5b567 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
@@ -177,3 +177,45 @@ int sriov_sched_event_req_gpu_init_data(struct amdgpu_device *adev,
 
 	return sriov_sched_handle_req_gpu_init_data(adev, event);
 }
+
+int sriov_sched_event_force_switch_vf(struct amdgpu_device *adev,
+				      struct sriov_sched_event *event,
+				      bool in_fa)
+{
+	struct sriov_sched *sched = &adev->sriov->sched;
+	unsigned int vf_idx = event->idx_vf;
+	struct sriov_sched_vf *vf = &sched->vfs[vf_idx];
+	int r;
+
+	if (!sriov_sched_vf_idx_valid(sched, vf_idx))
+		return -EINVAL;
+
+	if (in_fa || sched->lock_world_switch) {
+		if (vf_idx != SRIOV_GPUIOV_PF_FUNC_ID && is_unavail_vf(vf))
+			return 0;
+		return SRIOV_SCHED_EVENT_STOP_AND_KEEP;
+	}
+
+	adev->sriov->force_switch_vf_idx = vf_idx;
+
+	r = sriov_sched_stop_all(adev);
+	if (r)
+		return r;
+
+	r = sriov_sched_context_load(adev, vf_idx, SRIOV_GPUIOV_BLOCK_ALL);
+	if (vf_idx == SRIOV_GPUIOV_PF_FUNC_ID) {
+		if (r)
+			dev_warn(adev->dev,
+				 "SR-IOV force switch to PF failed r=%d\n", r);
+		else
+			dev_info(adev->dev, "SR-IOV force switch to PF\n");
+	} else if (r) {
+		dev_warn(adev->dev,
+			 "SR-IOV force switch to VF%u failed r=%d\n",
+			 vf_idx, r);
+	} else {
+		dev_info(adev->dev, "SR-IOV force switch to VF%u\n", vf_idx);
+	}
+
+	return r;
+}
diff --git a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
index 1bed50abec39..b1f8b6121ba2 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
@@ -51,5 +51,8 @@ int sriov_sched_event_req_gpu_reset(struct amdgpu_device *adev,
 int sriov_sched_event_req_gpu_init_data(struct amdgpu_device *adev,
 					struct sriov_sched_event *event,
 					bool in_fa);
+int sriov_sched_event_force_switch_vf(struct amdgpu_device *adev,
+				      struct sriov_sched_event *event,
+				      bool in_fa);
 
 #endif
-- 
2.34.1

