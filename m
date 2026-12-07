Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D221606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X4W8T6ru
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BD6D10F12E;
	Mon,  7 Dec 2026 10:17:32 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010038.outbound.protection.outlook.com [52.101.46.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FF2B10F13C
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:17:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=puzHRqImZV3sP4nXOgnQCwG+ZRWT45tsx1BvBjWuFLubQxVlRRjMLdr2ZDKl7lrCk0PEFDPY41DMkwL8HWY6c8Bfj0Cyd25bsmQb0Adpcvk1TzVl5H/0MGeCvCM8OweerFa4xesNlM8yp0mcAvK1V2NmTMv3MWjq4v7n6Ay93t2km3T20lA6bRnYKGYBoTPywrRFbl2a7yBdkGnQvaW1s+cLwnf+asZSb+9xcizBLVY2RDTyEgEYEjAdwjzOioJJBqP111k0P3RDoxjeYzYGjcN8XlF4sWi8mLXgTpcMCTACNj1tyZKrMSq5PWCpEVIDv18lkjNC5Pq04C1U8ByYaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VzraNSvAH3o7f2fNFoz69M4tnMm/qtVEdJfMLLOFuKw=;
 b=tIw69SODcVNH+iHHWZTVDHv7iUa+r529D2yYEUo07a7UGaPL1PlgmH8KkGxfEg7hZ9Y9p0eEHS/KWDUf+8EvjaaqCQsq3oveBTLi0XBeNeDHgJRU52JovWPCXVRYJw3jsh/DBK/4lMGub2lu24Clmuu3pg2sZY5bEfGPQ7fXuFLZ77xN76bnNbBYXwbEqCrm5zOynrmmVpgYQcESTZJiwDoYra1zjWFFcZh7wopwb57B0T2pnWWhNitCuXr5J6KwrXtRXu1oqF0ycvEY1Htq/ul34rtXCB2wW/qBjDeKWEUcxyYkFMjZktqVZ2Sp48/mo36o4niZkQTFGqSF4B/3oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VzraNSvAH3o7f2fNFoz69M4tnMm/qtVEdJfMLLOFuKw=;
 b=X4W8T6ru5y1seCcjo9NYAHyvMkVq7FhWXs+Z67ORtl4oGSAWhax49PU0VgdAGLRcQTYnLhjz6wxP054A/qQCW9TXw99K/SXFiFflHyWPCZsfuh/C+GV3VYODkIc0MhXnyK9joKcnO51W4vbLQfTJdT4Z2oOfu/vB5WsdSXgQBlk=
Received: from BN0PR04CA0018.namprd04.prod.outlook.com (2603:10b6:408:ee::23)
 by MW4PR12MB8609.namprd12.prod.outlook.com (2603:10b6:303:1e2::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:17:18 +0000
Received: from MN1PEPF000793FB.namprd05.prod.outlook.com
 (2603:10b6:408:ee:cafe::53) by BN0PR04CA0018.outlook.office365.com
 (2603:10b6:408:ee::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:17:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FB.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:17:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:16 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:17:16 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:17:15 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 09/69] drm/amd/sriov: read V2 IP discovery
 harvest data
Date: Mon, 7 Dec 2026 18:17:09 +0800
Message-ID: <757a46610f32ce2f30578a49deb58e7689b6b4d1.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FB:EE_|MW4PR12MB8609:EE_
X-MS-Office365-Filtering-Correlation-Id: c9e481f8-079e-4cf5-84f9-08df544b453f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: S7SwYPi/KsJaroWqlFY8wWS6y4uDSypf2WXsGG16f4ksR98synHkZ5onHvNeYVcq9U4JomTzqL5TrpwyFskTfbJZqvQ2tDzjlV/FEDdmCKGw+pKYPrx+QEssvqRcJVFeWwES/YNcOoi/arbpg9RMvdwvN4A6pWT/RsXl3XmuXwY8wo0ufUmtrabJIz//G7RebCoMUCu5Lf1qGWWl7/H/24nzsaxHijrwT/7LtvrazPVPaCIUraSzs9AbcGlN/qprOUbqKLQiJIP03o+zIeWztdj2LGKCxrdLXQIahdkCULBCiwjXocWZU69/cezd+H+LGRHcYAfgLBIZ2n3vBHt2NBbFVY6jAOJlORGGgL3Ey0Bmwfwkz6tIkegQYq7wQQp4ggNyWueJDT9xywlzz+f41ThYmZt1mVW/7I4sLPnLY5DJUDLwYzstNzkccEzytcg4HTvIS9XVzO191+R4+L+X92carq6B89uPW8pY1pOJl7hyfyhb+rtlODHwn7ww7V+DpjUpdo4H4CCpacF3V9EpwH3dHxdjraju1NyHTShzaytXM+71Nyd+WAfVJNC7wOPL5KyeQHomG3CLwK85hAZ3iamniRni6wMlm+bzCm1L+KCwA2bgrnlW43Kh8Ps0mPlmfyz/izBizF9oZaF9wtDqiIdfDa7cYj1xSZNxzAwAT+acrWV0T+zN2M4t1aYMB5yQNStVKc5qTLoNkg/VdqV5Gw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wCcWQ0N5zgXa0rq02eWpZkwnBzZu6SFnov4zLMKdhl0vZ1+WmWM9R19oVSWk0JXrxJ9pUyfseHGP9r3S0mfoG7t/dPwxJvq2LOobjdlX2VDTJidtXh1/t4gmlPsJxCNgtU19G8USErxio/uoBF7Fgf+ZhrTCgTeOWTNdbMCkwnlA4UxBUyyd3KdqEjF83k4dV8VFXvllWxZt3qQ5KST9Pz+F9EGw4OBBQw+O9of2ugUP+HYeXWf6AXOZv7PqmI90azokwO9Ywf/aN2SUhXlaQi8zx8fPvVHIKFcOOaFxLDeHDy4wXUE4jKLmRkRSk6/2ulmLC4cukzscBJdBay6Ru00Imy3luQ6JUsjs5ILvRaFPDGLWzuVi4UE7C1SOWWzh6aP38DWDGSGl4J5eJ9/AIZJuBrT/kKXuMUJqcmyaEFGl4JL39TIl+Xo+FXDO+jel
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:17:17.0532 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9e481f8-079e-4cf5-84f9-08df544b453f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB8609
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

Harvest table version 2 carries an explicit entry count. Walk that
list instead of the fixed V1 array, and skip NBIF the same way MP0
is skipped.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 .../gpu/drm/amd/sriov/sriov_ip_discovery.c    | 39 ++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
index 2cd9e90f13f7..5c61d61f9f91 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
@@ -37,6 +37,12 @@
 
 #define SRIOV_IPD_HARVEST_TABLE_ENTRIES	32
 
+struct sriov_ipd_harvest_table_v2 {
+	harvest_info_header header;
+	__le32 count;
+	harvest_info list[SRIOV_IPD_HARVEST_TABLE_ENTRIES];
+};
+
 struct sriov_ip_discovery_copy {
 	u8 *data;
 	size_t size;
@@ -226,26 +232,49 @@ static u32 sriov_ip_discovery_ip_size(struct ip_v4 *ip, bool addr_64_bit)
 	return sizeof(*ip) + ip->num_base_address * base_addr_size;
 }
 
+static void
+sriov_ip_discovery_harvest_entries(struct harvest_table *htbl,
+				   harvest_info **list, unsigned int *count)
+{
+	struct sriov_ipd_harvest_table_v2 *v2;
+
+	if (le32_to_cpu(htbl->header.version) == 2) {
+		v2 = (void *)htbl;
+
+		*list = v2->list;
+		*count = min_t(unsigned int, le32_to_cpu(v2->count),
+			       SRIOV_IPD_HARVEST_TABLE_ENTRIES);
+	} else {
+		*list = htbl->list;
+		*count = SRIOV_IPD_HARVEST_TABLE_ENTRIES;
+	}
+}
+
 static u64
 sriov_ip_discovery_harvest_mask(struct harvest_table *htbl, u16 hw_id,
 				unsigned int *num_harvested)
 {
+	harvest_info *list;
+	unsigned int count;
 	u64 harvest_mask = 0;
 	unsigned int i;
 
 	*num_harvested = 0;
 	if (hw_id == MP0_HWID)
 		return 0;
+	if (hw_id == NBIF_HWID)
+		return 0;
 
-	for (i = 0; i < SRIOV_IPD_HARVEST_TABLE_ENTRIES; i++) {
-		if (!htbl->list[i].hw_id)
+	sriov_ip_discovery_harvest_entries(htbl, &list, &count);
+	for (i = 0; i < count; i++) {
+		if (!list[i].hw_id)
 			break;
-		if (le16_to_cpu(htbl->list[i].hw_id) != hw_id)
+		if (le16_to_cpu(list[i].hw_id) != hw_id)
 			continue;
 
 		(*num_harvested)++;
-		if (htbl->list[i].number_instance < BITS_PER_TYPE(u64))
-			harvest_mask |= BIT_ULL(htbl->list[i].number_instance);
+		if (list[i].number_instance < BITS_PER_TYPE(u64))
+			harvest_mask |= BIT_ULL(list[i].number_instance);
 	}
 
 	return harvest_mask;
-- 
2.34.1

