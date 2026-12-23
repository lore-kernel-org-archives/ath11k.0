Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FF760A380E
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+jUCNxa;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jY+woNqh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=; b=2+jUCNxaGTCEbD
	XANeeJJHQxlrL5GKss3MrrouVbECeThxLOqtGSuu88Q+azGI9v6JoTrLpayj1FlN7daoILnAGXDex
	LfO3a9MkYPwxYlGyO3bZst6oYIpJ6VpwEac6aNGN+D3T86XcBwbH9EMbZ+uI7he9JUMza9teDRrGc
	K9AuAZMJaYbvYLQAOrnhxNVUSQk9ZHhcZpSMWILj+RWm8n3op6JD31FtrFFTnbrr0cYvANHU2PqGy
	e95P8s5xt6o4qwFk9TsuIIZEEQWaVyUD9ZNfUv/Lbhpn1PcPV7jBYLdpe8sA0huZ4Tr6Gmgi14h5c
	kyRUJ+Su/wKPSvhdcw+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLY-0000000D8ow-1k6O;
	Wed, 23 Dec 2026 12:21:32 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLT-0000000D8dP-023Q
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:29 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c4d28f75d62so276535166b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028485; x=1798633285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=jY+woNqh1XL5k2ek8xTtf+Jg4hIxXu6em6LhX9M5kPbUAuFwDov36wbo/f3hemP2ay
         ZEnz/REW+olOl01hLdHDF1PevtjokRZ77Wu4CWFSgaTp9nnfgCvLafu1m+3wkxe09ssT
         Yqr68qD045N8CNKWR9ogfIwUT2zb0oKYWBbpnGBrPmwBIoLa06Fy3pUjuJ2B5V6WqVIM
         LSaF++8rbw8qMjexDQcnueE9pM9Y4Vgf1J3U++UBdm1gKpWYyrFsNTudeCsP6RSdbdgF
         Zfg3JxLrzu90QMWHhKG7zCLbCYFaFO990/V5Wac12+5zETDP+nv935kAVxwT+lh4hJDZ
         GIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028485; x=1798633285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=bqKddUWhfwewcL9Br7oBiE06XdWM7xLGEcD0Whc1oBK2Ok1HR5CnwB86jBUMea31TL
         MdLFDkU0mTb3NWvPj7SaZ5vA8DmCj498c5QBB2Duzm3HWWJgDf/r8cQWtJPxdkyEeGcd
         WyXdVU8hmWlvxPxyvHknpOIRohwYV5t8+2i9d4WgC2mwnKbV/szGcWIwTeIr0M4Gnh9o
         WibOX0lmUBDqtxePKmdHrH+2yieCdY7rSgPPaPnmFzGd25IPhPy+h8JkHyInlx70dOvs
         Nr5Vejb8Ms7zHyeFLFZ++n/ZctwtKtNkPUEoMh0vXg7IsnaGp/EFNt9mmMVMUK3uOJtg
         dHpA==
X-Forwarded-Encrypted: i=1; AL+hErFaA2nRKMLgXBbt1MG/H+kp+bmP53ti4Hy+/yFMGYv7zIDB7Qhg0Fhe5Xmg+yuwrhyBPgZurVA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGAxg4XLb5iTMuMnnrnTGDCNdPjX85/R08p7T7OyD1qGQ1DIqc3
	nRI8dhqTrOlrHQd46Qb9PCE7vo4aANWf6yNKfPCWydj5XLGE6E1ftx957eCWauNw2A==
X-Gm-Gg: AZFdTZeDzrUQbmq5RRij5KrkbPXMpIARs46q2sQ/8HZM98aH+jFU4pjIBcCOEKLh0Y2
	XneT1bH90qE0ZP1mERcjqMZxcRjmzr3v+cAXD6vOfxI1BSqemYk5EgdffO9neU/2nlHxqArzcK1
	IjX2QIcCFdsWUpn7MC47cXzvLQvRwvaNkIxZ0ZxLaDxA92NPxm7lBmb6FFwk6PgzYmaqADeeIFa
	OXZZIKq/rhkLBSCLoqKMTuDQQ/cq5WA1L0gwVT9FiJ3qEjW1TFah7vtnk6oRa0VtZ1np0tKWkNR
	oGF+YhyRRianFCS3O1iBcowsbdUWRkLGPhCWwBimaLsrN+GY+cbnjqWL4VO/gW11gQGku41PglJ
	JXPavyb8gsn147Ib3+cAtxVlOhabzo6KgVHeiYp23xxDqotMT7A8OsLf4bMamKPYgmbSdsEvLEP
	bZQJFWxXg0rWd4aypHXwW8cb+fZEc5sxmMFLkeyxCo9v8mLVZX98x8uYV5x1aEn4GcQxOXScPAa
	ouH4S64lVlat8PPxhjHcwTapPiQ4F8SYf1FW4DGsZzoG55NVEkBJ6vEEvB4YuxBbK7EkUOmgj20
	7MrTzbmlz5Vzr+kKc8bX3l+7XqmPDLVb3Qf/IHpZ5EJ8iWwKC5U150w+bFevdKtkX0CtXyBz9FV
	rHIPSNuWzMRB7lo5f+tzbZybtJPaN5KZ7Ixzk8E2D6itT5hPx1iy6q+9xKB6s9VWqaaXvZDfvUQ
	bz5yVvE5FPPlqpo5DylcReunuBxKsGLde6+Xa1FNzfPT1FBguuI81VFjCKZffB6mZ+OfnRkTdaT
	StYYxVUSNpHfy2oOm4xnckZMmcXhTW1a7ASWsnYZbSo/oj8g3pnQQ/y3qlbyia+jRXRNmMnvWIQ
	9AB77TPUyCYC7hiliDXLD3bpW8MRZVifsw==
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr366519966b.13.1798028484953;
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 6/7] wifi: ath12k: bring up the non-transmitting vdevs after a CSA
Date: Wed, 23 Dec 2026 13:21:14 +0100
Message-ID: <03ce8e600a5102503522e1f80502c4720efa730f.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042127_163263_6A6518D0 
X-CRM114-Status: GOOD (  10.42  )
X-Spam-Score: -2.1 (--)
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

After a channel switch the vdevs of an MBSSID group wait for the beacon of
the transmitting BSS. When it is set, ath12k_mac_bss_info_changed() walks
the waiting vdevs to bring them up, but passes the transmitting vdev to
ath12k_wmi_vdev_params_up() each time and then clears is_csa_in_progress of
the waiting one. The transmitting vdev gets one vdev up for each BSS. The
others get none, also not with their own beacon update, because the flag is
clear by then. They stay down after the switch.

The walk covers all vdevs of the radio. A vdev that is not part of the
group loses its flag as well and stays down, too.

Pass the waiting vdev with its own BSS configuration, and take only the
vdevs of the group.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b5604fa08355c..8fb5f740271b6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4995,14 +4995,21 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 		arvif->is_csa_in_progress = false;
 
 		if (tx_arvif && arvif == tx_arvif) {
+			struct ieee80211_bss_conf *link_conf;
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				link_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!link_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, link_conf) != arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  link_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}
-- 
2.53.0


