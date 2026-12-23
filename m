Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A086606A69B
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2PG8f0H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=jVPDi6hI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lL33XfkG;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih0L9y7l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=y2PG8f0HF9Tnyw
	zwUZtUN/zSodz/QvXvwKK2tgR9q1mVy4DfIgUGFe4GUo1k+bKXvRcevDS0mz/Jnuh+D4RGFqlgwjb
	/KDo84OHsQKk1fYTwTYuMlo89n9xngsAPVozV26nr1eqwqVnlKp/Pj9cgCGJU54S9wDQAKVdKykc7
	L4st5YROlpVDQgxmR+W7f0Iq5V32cs8m1HFSO8dP813U4Kiest+/Rsza6eY7VJfgsI1Xt/Tdtg9JP
	Pc1rQPaGcw5dOm6tANGTzziAFNbuAUHX9D5ayc+86Bcd3DyDzrfqgzIC9oa69KTLHtmWP/k0RhyVz
	bzAChvcu/4sQbNho8fWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOb-0000000CfRY-0SII;
	Wed, 23 Dec 2026 07:04:21 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOZ-0000000CfPo-2yAz
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 07:04:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=jVPDi6hIaDpDyA3NhtlhLR+A+A
	WE8j6+pa083zsCAjoiQucuRcLmetDYVfwGTE0xDi5HE3naparOtl1nntZVXVI0qqQfy6RktWNs84p
	mrNv4OmVICaqiWB8hJTFbKUtPK6NrUV/0WW6BuMoDNNZForqEwbBzzdfPuGBLbYA9mP1p3rVkkOH8
	yx6/BXevpRGrEU1kVJVVdZzQ097SRslCIILBEis86BI6NLRAVWkevBLESfJAAv/SVxMxpybl1qKG1
	3uL/fxdk65OcjkpkRf852bKS6mPtaf9ilZgjE1KTamdDsQtmrjMJCckbF7dmRc1c+htnsl3GG2mu7
	EnKegzQg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOK-00000007Qse-1cQV
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:04:18 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41G5Z2288320
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=icIlQdfMbXg
	sAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=lL33XfkGQr08JJ1vDaUQ2Q+P5cb
	hPHhNYbe/lXcZE4+Tl65mthY0kgy1olC8sSU/LDR6cAGLR0u49rTTHrQYRORjr7Q
	L+wpY4/ApfR15H8J1iAK7QQugIXw+9J4ExEUyebmqnDrFrXIZxaD5QN7XVu+0OdS
	hlkmmJrB7zES5fQULwa68mZfDEyrVgUqKKt2uObMmjPbuOBeKHYYBPpXulH+XgwC
	10erB4TZKVx3YNV+6SrCFH0culNIZ4MFmWFS94yW3vRAwYKflK3+YAb+0RoFVyFm
	9y6jYFPHnJWCjuhEzzEPV19F1ZIpUBU5FGFhTa43xh1Z1ACKjdIOlZ5HH2g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5rnuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so24711875ad.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009438; x=1798614238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=Ih0L9y7ltM9keL4To7qqPO9acqdxFCcaTQq7crZUuXGbNiWd1gmvbghNu+VN0EIdQX
         rpUKWxqOXcVv9lw8N1jkthqm4welbcG/UuM2482iSh01xp7hWTgau9Vsv3CHn0oIy4m3
         NMO9DHjkCaYqP6j1+cKXnnvNkJyPGdPyuhqreXsh2iUEyIT6tIU3LpuXKPRa8RAK3z/s
         sjxX4e05BppA5rX/Z8EhDcEquAMBxbBqtf5r827FmywYhRQIDUNsuzhU28GfdOravSid
         r4HHvm1nm7nABnmv23iJla2JlomHtWQUVmrIipWAkGkJpgife4B50lNq/qU8L0FkF5WF
         UF4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009438; x=1798614238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=CbMY2QE7XDh+Cp0WDMuzQur7+JIZe1hZ9qLYYfLulfOeaG3j8gSeC/UC1A/t67A+IH
         7yEDwfdc4PKlJb6IjiFWfq9fEtkgt3zwm9d+QQsVd4FjHS5j/XFHHnN2fZfkiI23Acbm
         4iHdg7OJVj+lVqADN0YJs4nsz9bWAzPY8Tgr6rRXgsQc2WVpLVNRtbhUPTpmWAPnv5p1
         +/Eba+zJ8Fh+uygDeTZ8HtykiCWurR/9ssJZX/2T71bJLm7SOfmWoglVLJqOZLR9Itpd
         bwFjKRRf1o1F8MNcE3zmOc0IgFtdQWn/DyE5LbzDAJVgylX3tdRtCsiInAToFm6PB8Da
         1o6g==
X-Forwarded-Encrypted: i=1; AL+hErFH+ebodJu1lnOa9F1ZziD3MUikkmHXEDL1IhSJuV+O9X/BrMOtzygeVmdd8XWGXfjk1m5JaqU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFaBfQyyJVbJTCZQwF4WzGPoPO6+YFY/Az3BYrFkTFKLnKMQvTp
	/tgOHKvfaLXypDwoQPxlKiIqHyR1FJANbZ+7vdJLyVfptGy2OlNXlSO6cJaQyjzDif9N4trVmeA
	XN6r21cEfG8vOldvYxDgeW48tAu98XpQsErIKPjivxh7Slv7ODE06fWxya+h4AmAP
X-Gm-Gg: AZFdTZfixsZvbqk3hKsbAZH07VJv9aLLQ+WwTFSxyVVRDufW9NruAlzsjNMZ8zSCuod
	lGw+Pd3YV3dBjmKZl3V5u8W9HYRXnhupsJsLXZeMan63dMUyQlrcktQcuVLoGUJ8z3Tn1m0tyJD
	5RzJnaZ8PN9ExqDvKPFjrKcD7BcqEqBCv9s+EL+VVpu9Wjg/Zk3bXvORpfO7QU5A/gIcXwbb5mk
	2deiu4canVypC+nFA37PO8L31zuQe5bOiVfyH9ZoQTg3K1RwPeDnP0UYgdwldq1UVSiM0Yqe7Bf
	vFEPOfLfRZLCQTaL2KQvz+GAQO22RJbW4Z1GEwXz8FG2LW2nbZ6XwymPTOLbjbzW3lZOG+ysyrW
	oKk8oWBxKuzF8NWZohOu1QJV6ui+C61Uel4nhlPU4oP2q2uRMlj4kzESOUylm+gq7HEweI+4uL7
	AR0xnf1BWLuDpDhVq1ncoRAYCM0t8ebj1cGCZfSjuX/4fuZWI=
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr42066705ad.19.1798009438130;
        Tue, 22 Dec 2026 23:03:58 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr42066335ad.19.1798009437469;
        Tue, 22 Dec 2026 23:03:57 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:57 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/7] wifi: ath11k: reject a second DFS AP on a different chandef
Date: Wed, 23 Dec 2026 15:03:38 +0800
Message-Id: <20261223070339.2177493-7-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX8IbCI3JThWyj
 AQnVDkDa2hwf4GyE1qBrDmpVovDPjBM0iPstJmWTW1p2gV/uYTuxoVM8ZEn0Mi0/lOBwvw9Amkd
 iZP7xIV4U07KH3plSeeqrJHDCFXvvVvxXo4FYvNh6e2xDqv/T/IJBjhwVDbS89p27UpbIFexmxO
 1jNe55vX2sfPzk3wOpWtHHoTTmzG31nEgVyFb2DVoUNUS3gojzAn2f9g/isBiDJimPS6kiJEk7N
 UFLy0xe1oyBnbs6q76B9+ZD06RwC+AAvn61KoDeDwhnr7mrnGAbO+i1RR3pblyLECPpYwnq+14z
 7+XE16GAnAbcMsX9jBpJTEK8bA7MNqUE8QdkW5ojBHtnqud+1sbyF38IqNFRZ7dqEA+5A0RfvZd
 Tu3cSF3u9JIAw2mmU1U/qevNd/EBvcaYOPspdPSdzG2SgaQGWO8D0tPbNd0Thqa2uMIvFK1Vrhb
 BKHjLt2lWL4G6WHPb7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX64eninSQEBZE
 XEizg7/vQdOW6l7wmQfX5suziSg1I3uJ3OpSnjeVs27wrz4J14TTfOiWwfQHEH+ztJgk62O6D6i
 wil/ZleAWRJamL2NbVHSlc/mfgUiRSc=
X-Proofpoint-GUID: cFX0YZX3yQGlhxsDWFniq9gSRjdt0gkM
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b725f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Ex0ZyWzSmbX-Rv-65fUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: cFX0YZX3yQGlhxsDWFniq9gSRjdt0gkM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_070404_764388_8845D46C 
X-CRM114-Status: GOOD (  20.99  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allowing APs on different channels also makes it possible to request two
different DFS channels on one radio. The hardware has a single radar
detector, so it cannot monitor both DFS channels concurrently.
Channel switches can create the same conflict, either in the requested
configuration or temporarily while the APs move to their new channels.

Allow DFS APs to share an operating channel context, but reject requests
that need radar detection on distinct DFS chandefs. Check the complete
proposed configuration, including APs that are not changing channels,
before disrupting running interfaces.

When changing DFS channels or bandwidth, release any conflicting old
DFS operating channel before enabling the new one. Keep ordinary
single-DFS-AP and AP+STA updates on their normal restart path.

If an update cannot be completed, report the failure rather than a
successful channel switch. Keep the driver's view of active interfaces
consistent with the firmware operations that actually succeeded.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 205 ++++++++++++++++++++++++--
 1 file changed, 189 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2546112c7961..293f89e48e2a 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6761,6 +6761,92 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static bool ath11k_mac_is_dfs_chandef(struct ath11k *ar,
+				      const struct cfg80211_chan_def *chandef)
+{
+	if (!chandef || !chandef->chan || !cfg80211_chandef_valid(chandef))
+		return false;
+
+	return cfg80211_chandef_dfs_required(ar->hw->wiphy, chandef,
+					     NL80211_IFTYPE_AP) > 0;
+}
+
+static int ath11k_mac_validate_dfs_ap_concurrency(struct ath11k_vif *new_arvif,
+						  struct ieee80211_chanctx_conf *ctx)
+{
+	struct ath11k *ar = new_arvif->ar;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (new_arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+	    !ath11k_mac_is_dfs_chandef(ar, &ctx->def))
+		return 0;
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		const struct cfg80211_chan_def *running_chandef;
+
+		if (arvif == new_arvif || !arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		running_chandef = &arvif->ap_chandef;
+
+		if (!ath11k_mac_is_dfs_chandef(ar, running_chandef))
+			continue;
+
+		if (cfg80211_chandef_identical(running_chandef, &ctx->def))
+			continue;
+
+		ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+			   "rejecting DFS AP vdev %d on a different chandef from vdev %d\n",
+			   new_arvif->vdev_id, arvif->vdev_id);
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static int
+ath11k_mac_validate_dfs_ap_batch(struct ath11k *ar,
+				 struct ieee80211_vif_chanctx_switch *vifs,
+				 int n_vifs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	const struct cfg80211_chan_def *chandef;
+	struct ath11k_vif *arvif;
+	int index;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->is_started || arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		chandef = &arvif->ap_chandef;
+		for (index = 0; index < n_vifs; index++) {
+			if (vifs[index].vif == arvif->vif) {
+				chandef = &vifs[index].new_ctx->def;
+				break;
+			}
+		}
+
+		if (!ath11k_mac_is_dfs_chandef(ar, chandef))
+			continue;
+
+		if (dfs_chandef &&
+		    !cfg80211_chandef_identical(dfs_chandef, chandef)) {
+			ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+				   "rejecting channel update with different DFS chandefs\n");
+			return -EOPNOTSUPP;
+		}
+
+		dfs_chandef = chandef;
+	}
+
+	return 0;
+}
+
 static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
 {
 	const struct cfg80211_chan_def *cac_chandef;
@@ -7611,6 +7697,10 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_concurrency(arvif, ctx);
+	if (ret)
+		return ret;
+
 	reinit_completion(&ar->vdev_setup_done);
 
 	arg.vdev_id = arvif->vdev_id;
@@ -7820,19 +7910,88 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
-static void
+static int
+ath11k_mac_prepare_dfs_chan_switch(struct ath11k *ar,
+				   struct ieee80211_vif_chanctx_switch *vifs,
+				   int n_vifs, u64 *stopped_vdevs, u64 *up_vdevs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	struct ath11k_vif *dfs_arvif = NULL;
+	struct ath11k_vif *arvif;
+	bool shared_dfs = false;
+	int ret;
+	int i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &vifs[i].new_ctx->def))
+			continue;
+
+		if (dfs_arvif)
+			shared_dfs = true;
+		else
+			dfs_arvif = arvif;
+		dfs_chandef = &vifs[i].new_ctx->def;
+	}
+
+	if (!dfs_chandef)
+		return 0;
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &arvif->ap_chandef) ||
+		    cfg80211_chandef_identical(&arvif->ap_chandef,
+					       dfs_chandef) ||
+		    (arvif == dfs_arvif && !shared_dfs))
+			continue;
+
+		ret = ath11k_mac_vdev_stop(arvif);
+		if (ret) {
+			ath11k_warn(ar->ab, "failed to stop DFS vdev %d: %d\n",
+				    arvif->vdev_id, ret);
+			return ret;
+		}
+
+		*stopped_vdevs |= BIT_ULL(arvif->vdev_id);
+		if (arvif->is_up)
+			*up_vdevs |= BIT_ULL(arvif->vdev_id);
+		arvif->is_started = false;
+		arvif->is_up = false;
+	}
+
+	return 0;
+}
+
+static int
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif, *tx_arvif;
+	u64 stopped_vdevs = 0;
+	u64 up_vdevs = 0;
 	int ret;
 	int i;
 	bool monitor_vif = false;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_batch(ar, vifs, n_vifs);
+	if (ret)
+		return ret;
+
+	ret = ath11k_mac_prepare_dfs_chan_switch(ar, vifs, n_vifs,
+						 &stopped_vdevs, &up_vdevs);
+	if (ret)
+		return ret;
+
 	/* Associated channel resources of all relevant vdevs
 	 * should be available for the channel switch now.
 	 */
@@ -7842,7 +8001,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 	for (i = 0; i < n_vifs; i++) {
 		arvif = ath11k_vif_to_arvif(vifs[i].vif);
 
-		if (WARN_ON(!arvif->is_started))
+		if (WARN_ON(!arvif->is_started &&
+			    !(stopped_vdevs & BIT_ULL(arvif->vdev_id))))
 			continue;
 
 		/* change_chanctx can be called even before vdev_up from
@@ -7857,28 +8017,37 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
-				continue;
+				return ret;
 			}
 		} else {
-			ret = ath11k_mac_vdev_stop(arvif);
-			if (ret) {
-				ath11k_warn(ab, "failed to stop vdev %d: %d\n",
-					    arvif->vdev_id, ret);
-				continue;
+			if (arvif->is_started) {
+				ret = ath11k_mac_vdev_stop(arvif);
+				if (ret) {
+					ath11k_warn(ab, "failed to stop vdev %d: %d\n",
+						    arvif->vdev_id, ret);
+					return ret;
+				}
+				arvif->is_started = false;
 			}
 
 			ret = ath11k_mac_vdev_start(arvif, vifs[i].new_ctx);
-			if (ret)
+			if (ret) {
 				ath11k_warn(ab, "failed to start vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				return ret;
+			}
 
-			continue;
+			arvif->is_started = true;
+			if (!(up_vdevs & BIT_ULL(arvif->vdev_id)))
+				continue;
 		}
 
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
-		if (ret)
+		if (ret) {
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
+			return ret;
+		}
 
 		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
 		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
@@ -7889,8 +8058,9 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
 				    arvif->vdev_id, ret);
-			continue;
+			return ret;
 		}
+		arvif->is_up = true;
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -7900,16 +8070,18 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to stop monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 
 		ret = ath11k_mac_monitor_start(ar);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 	}
+
+	return 0;
 }
 
 static void
@@ -8599,17 +8771,18 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
-	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
+	ret = ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	mutex_unlock(&ar->conf_mutex);
 
-	return 0;
+	return ret;
 }
 
 static int
-- 
2.25.1


