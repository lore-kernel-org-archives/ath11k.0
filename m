Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87A560A261A
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y/zrHGr/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ubgCxzS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=; b=y/zrHGr/pY6wf/
	26aeBw+CliXhNOl2/TvKB/9fck8XbBM9gQe21YRfSi9JvpS+lNCwFkTSAxipyDIStOS/UcS319S3l
	yrOcIGBT+yg2czMCwdJVNz78sUaC0iivtyI5yJjumECochqn6v4OWL/JYIJfSTdRuUyZlNKzd36OL
	lWGSfMUtJmcrkyJfVSMP4L/XiVdV/H5N8QQv8x0/qXwvpYJzwaxoOe31CCALREzi7+ywC7b0deKXE
	Zq0gwLjmpFVimkkqiewjEdfLKVeQyGVgkg3SvrA++pYC0CoBuPAZG6mqOYl51wJekLquswCMrI6EG
	A3kNMcw2rYm0iReHF6ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWC-00000002Gre-37RA;
	Fri, 18 Dec 2026 11:53:00 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW9-00000002Gj8-2dDo
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:58 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55995a9ca3so250367466b.1
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594776; x=1798199576; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=ubgCxzS5RgxFMXyGoRZmcsngy/8VYuwir+jBx+zCb1z2Q/mElvbfYP05AadlbbvuVH
         QWLgz5ufD0hpKrRQgJjfPHSbPZuE+jOV69Q00IxsQ+2j5eoYVW8ax/3nbvTTORlCxHmA
         4PkP/c1DJ/grZApgyY0rTTyOqJkgt/Yr6IBTnJVMAqqjoYqkveB7ynCNkPQCUrvAu9qb
         KrHMv+AtRqH7NkpI2bskC8X7PqncCq+w5/1i26lZyKs9BMMnoDXWj55POo1o9yeTbm67
         A8VRp+ULUirwHhyrkSKMagRTgo00x86v5ljehwkO1+ocsh542W4gerogYLQQAouz+riF
         Goww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594776; x=1798199576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=SF2XLCZUQGMImChJpMp6gfK7kM6AL0UPa8xBWz8YetqVSjG84wgiXlwOtQons8npTm
         Hf1v+6SwcFGuZKAx98ObIAs6mm83Mw4BW1+t3A9FnCQlwTGEoCsXRIT3EOaOW49lwit5
         1/hDAYfA62omBruMLJsoRPSCN/rxW80kB6WIanfiVbGdaUwdYIjNNc2AbQU/Q414w+UX
         teDMXXA9E+ckAK/nFKQqAEZibfi4LKoxmxLUX0x6uFoKXKGZinSd76Gnl20pzCHRwwyH
         kLdFnqJ1F2SniThrkcAIrVNnYJTu01LytZNgpZER5RzrMg5FkJ/b4X0//tYtRBDcbVDV
         DkbQ==
X-Forwarded-Encrypted: i=1; AL+hErGyYDzieQRhTyDFIBkKvuSeyQrT9Wqryr0dyLFV/pvEgWtegwi+i90V0f/Zl/C03O7Gy+5o+4Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uGb7jcu1Y7dCk2q4r7Rnt4mrHFenu0znDqxZ7Eqr98VO9oGibrA
	2M1J1WRL3jZ8RtTXO300xkPlZRLsp1OQnUYb13id59Ewc97PJopZmgQBbWzBTz9fag==
X-Gm-Gg: AZFdTZdbz9PUAqXTmCgKzsG49CZ+dSyvsky+fTc7A9jGhapoE5Fg7S2AfDME3uieSwJ
	A4BCIG3t+LAILlyS828n1AICDaLhJDFpYjCxZyNf0Q7E7l1Cx48dprTv4x8IjvnpWxZ9d32kLuL
	sPPI6L2qeOsDH8aoRQKOBQ4FL4YPA85pf8D2kukldxInXirrkNfWfObmoeIKlh3k6M4uJ6IADOz
	NOq25n5aV2z6syf00nCJgpyE3hbQJ2myNwgQKMIJD4ZxP9eM+O+kVgpO9YoEN3XdrFUmes2gEMm
	W/ej3E5B5hZOQI9BmfCRxEm0i77axBceOkHDQfcTKG0+Gn/4dRurHyxh1DOkd7+KYx673Nj0ZZz
	bAcPbKTEkAMsgiF5K6uWyaXiYQgDLGu5KqCgeN2SXaj3bJHsMyPk5nz/kN/5X/4v9YAFKFFwj8T
	XPq9FmOsnqvBJeVvIPJ+NZ4PvJK7Ai0ZBSGsC58EVmNPUkTiIH5RARHpRl2EQStCntnoKQkBkIn
	/Cw14DGi+hToIu1o33Z7uFjdWpoO6V9URsnRiyx/KKDj9iMVxrlMi9FBo5pu7ewKA6Vg3AVpJVI
	0jM45wrfwwqdN3zDX25clA5+N3h9F2jmc2qWlJ2rydPwgucWpOJ2UTODFt32lqLni7j0booS2nV
	gFZ7flZGrT2qccWZNB0uNTqqUcssnfp4gQuDxBXW1A0rQSuMhDnfVCJTca+Kq6NnPDo98AecWZI
	RteMBsX7B3cawQlKGJKrdsnRDspuF6dsuNhxt2JggZgyDbI5ORbeLzYqWt+UQoJ2RjogQeFQ7B0
	nI/01ZhFnRIzRkHHTOsCI8aOBIz5qZ3Ku6oIARRlWhnbGLfauLY4Y2688dfQ844bSY8OTA9yhZL
	VktKzZCN9EwZlJ5Rpr+Yu31t5vZDi/GPCoM=
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr361692066b.38.1797594775924;
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 4/8] wifi: ath11k: wait for the data path before a station is freed
Date: Fri, 18 Dec 2026 12:52:47 +0100
Message-ID: <20261218115251.1475297-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035257_762240_D6F90B5A 
X-CRM114-Status: UNSURE (   9.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX and TX completion paths take the station of a frame from
peer->sta under base_lock and use it after the unlock:
ath11k_dp_rx_deliver_msdu() passes it to ieee80211_rx_napi(),
ath11k_dp_tx_htt_tx_complete_buf() and ath11k_dp_tx_complete_msdu() to
ieee80211_tx_status_ext(). Nothing holds the station between the unlock
and that call.

mac80211 frees the station right after the driver's NONE -> NOTEXIST
transition returns (__sta_info_destroy_part2() -> cleanup_single_sta()
-> sta_info_free()); its synchronize_net() comes before that
transition, while ath11k still has the station in its peer. So a frame
whose peer lookup finds the station while ath11k_mac_station_remove()
runs on another CPU can reach mac80211 with a freed station.

These paths run in softirq context, which is an RCU read-side critical
section. Call synchronize_net() at the end of the NOTEXIST transition,
after the peer is gone, so every user that found the station through
the peer has finished before mac80211 frees it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..09fc64755154d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10005,6 +10005,13 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		spin_unlock_bh(&ar->ab->base_lock);
 		mutex_unlock(&ar->ab->tbl_mtx_lock);
 
+		/* The data path takes the station from peer->sta under
+		 * base_lock and passes it to mac80211 after the unlock, in
+		 * softirq context. mac80211 frees the station when this
+		 * returns, so wait until those users are done with it.
+		 */
+		synchronize_net();
+
 		ath11k_cfr_decrement_peer_count(ar, arsta);
 	} else if (old_state == IEEE80211_STA_AUTH &&
 		   new_state == IEEE80211_STA_ASSOC &&
-- 
2.53.0


