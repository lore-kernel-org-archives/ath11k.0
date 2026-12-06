Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BCB60A3832
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eojLppeN;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Rg2KqtR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=; b=eojLppeNuDVIXU
	lHvJnq3PKdbE0HiFPnXxn+MSsUmRcPryWf+JGTcpnDh5rdlNCclNckzUBkKKIxBT9UqtdBwYYdB2M
	YSpglRXVoyt29RBL6CBLDHGWrSugWbD6MpsrgVu+fh0tvTM9J251qcBDRMsQfG37CLtHKIVq2Oav2
	ACazRl4EFZzItzIbq8T+yIgQwXFXSU2ktUPl/9gL8ds8DO1Dhyxd8Syo3d+Nm5AZMuMm0uYiOekib
	1ySqPWDDcfXm1i/c/7xjJBm6LCWG69HIOFU19yxRbyIx5ktItRlL6TQYXpGbKYTFL1fJ5qaWglMhl
	EfOBQGJPVAsr98kx3JkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHr-00000004C7O-1fhg;
	Sun, 06 Dec 2026 23:04:55 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHo-00000004BuW-05p2
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:53 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5329af5fa7so205762566b.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598289; x=1797203089; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=Rg2KqtR6QWwBPpVGSwLcstuYkJOeXYlomiwS/buY4blh8pwX73O4oodlanrMnOZp4f
         5Bjk1I/0JWNLzABEtbo7KWJEJ9O0XAe0n3cDVXASiTShxj+bvwEZ0auPOIxgmlyVGwje
         THLX8msND8WiJsNTxh+EdfYpFlIwoBkBMR1AvnIraTM4ME8zMz1sZHLTuMqQ2wvGmOby
         89OrV6KmXKlBxEwdRaqAlRbLC0ecUYZ1QPZu1qydfqYOjWqVM2cdGmA2plLrUgFKGYH8
         Uybo68VDpEarlmciJ4PnU9C6Lvnlhv6b4IrBPLdpQZWp25dVbmpyJJCWiAmi8+ZTbf6J
         52bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598289; x=1797203089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=CcQYCyIoDgGq81vKPeHeTu0UqSJkd/ZeehrgZuOvQKQaz+v5gXF79A/I/4QXmQIvy5
         5+l2kDek2q0cMKPZ1bpFVrUddv9/y6QcbMr0ez5suFTynK3Pdc+IU+OrpRyPYzYO3dLV
         Ye+qWRqJUtpuGMdpWvTvsVSZivLBIOF0lvPUq/fJOeMQ/Z0yuGI4F4cSfPw3NiYJIMEW
         LfAX0TDvap0qg8DK+td/IOWWDYSYUKpRSTNc1AaXytxJDrSfkYMO+6JE8Q2YY0WrnYqW
         ROyHTFUpaZqg99WWcqvnizsEGd0Iycs9mjjpIM5Sm9Cfni6e1Uq3cjLjZVaUIcdZLhBK
         thKw==
X-Gm-Message-State: APuU4Z987f7qkFO7/Vy/ZgPCpCYd0y8VipTBEpqnyq4TLpJ3YvFdy1Jg
	OOJYNa2KhuQdVuy6lfqYEox7wfRFPFewnUUT+wBW3ReytBaGRmOMJF44pNxFSwZ8mg==
X-Gm-Gg: AZFdTZfT4sAQ+/F7hTcImpbNCGUX2xuiKbOEMZ9W2vpUUpL61udHnxc1+NS3h5rggjx
	VqzMnxMSZV6s8y7J/Dz1DcJJGW6GldV2J1Jn6FBDGQltWnzrsPIxlVaUOwBqdpv/6JjOKii7yN6
	NWLFjTS6QGbElkUKh8dt1ch73E6loFH4+HAjOjqwu7OYEAxyTpikQw7dCzaB1UzJZfvyZHamdVP
	CdQqRa/lWNCFd6pGAkeSial7TwtNdPaiNXDgwhBAAa2mvZ3wN0i4R3AKNulEJ8LOaEauTwjhnK7
	8zCdnTS2g6hndgStE+rgdB4Iy0DwzNyNBBXfsEYygt6olvn340IoQ3HLJFzZZuYS5r+GHg0MZGR
	VI8SV2j3msoEV7xdqj4Qg1KzBJ/hQfrD2sUXTbCm9NVWc38zgKpWTJy1rKyiI33aZGSZth4emfY
	K+GAf4mAPLhYatcipiXEeigV3vJCLvBkgYptiPl2spDvlkJ89NNsGS0Ir9puY1hnAPTcqmbKRmY
	Vx+asgevjoXaNL8mtc3njnOvf/uLivAX9tvW+rd/W7V0hPAyjPQPZjecFzrmn5o4IwOCLMgBDdf
	VfFKdfqBRiZ47InqBGUby+G1mZ4mVOfj50twvXmP7PuQ+wJCkXvxFJJVAvyE6ji3kvfV+X00/w1
	V1iMUKGGpsIftZ1u1B3EBjRxz0Bt6O1XQHXTBJ8oSJ5SSmXwBnmOS3I/slKBX1omPvsjvUoK39H
	6PGT4V4Zcqhce9REUk68QBSnjsF3ivsdUkSizJfGZhxvtBUFBAtpFVOeMbZdmgXgqn0nKpF7sX4
	PkP9EaeMMafwJZb8/60j+E+4scfB2ElGRKRIPP+oVOZ/YPbGJalA+wG7N1I4pGSIGGngUkDJN0k
	ddFFHLNniMfcYeChHga6nZ/F8WOQplE34V7hLmehXRw=
X-Received: by 2002:a17:907:d16:b0:c55:4b52:5116 with SMTP id a640c23a62f3a-c554b526915mr175187766b.26.1796598289434;
        Sun, 06 Dec 2026 15:04:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 07/13] wifi: ath11k: do not fail a station state change down the list
Date: Mon,  7 Dec 2026 00:04:30 +0100
Message-ID: <20261206230436.620621-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150452_092375_E46D4BC2 
X-CRM114-Status: GOOD (  15.79  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these
leak. ath11k_station_disassoc() returns before it clears the peer's
keys when the RTS/CTS protection update fails. Log both failures and
go on, and return 0 for a change down the list; the warnings still say
what the firmware failed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index aecdae6db2451..e68389552e7e2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4981,7 +4981,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 		arvif->num_legacy_stations--;
 		ret = ath11k_recalc_rtscts_prot(arvif);
 		if (ret)
-			return ret;
+			ath11k_warn(ar->ab, "failed to recalculate rts/cts prot for vdev %i: %d\n",
+				    arvif->vdev_id, ret);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -9909,10 +9910,8 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
@@ -10066,6 +10065,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0


