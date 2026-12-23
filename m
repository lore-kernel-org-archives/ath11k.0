Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70424606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R2dzGzQK;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OEHN040Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=; b=R2dzGzQKRfD6d+
	MN8pAMtKiIBwVeYxU9VLbqKRV3MdeBHEYXQTSgooVFM6DA/A0YRtHKllqadPPeH60vBUGGJTCHrKz
	CJGrkciIZtd4Z1FL92fHYYs/FHFSuv8MP4fu05xci4dNyhAQlIb7ZjOoMlbIgjuXnQd0M1Oo9Qy9+
	rlKAPlnSVTFDwmJHXQuUEr1PgzLEgG2wfM7Pl2vHKZ9xVuzADIJYpKEoqKA4lVV+F+L0CIp9EtZAS
	9ucA4SBW+McgIsojU/L65bfGZaL32InWKTySxRIqsHRlOk6Gsq3BjtobSdy99zcown3qNX3Yk6HAv
	dBLU6HCejbyqNqa84wxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFzi-0000000CcFA-0YAV;
	Wed, 23 Dec 2026 06:38:38 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFze-0000000CcCE-1BXB
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:38:37 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c56bf0629c1so306931566b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007912; x=1798612712; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=;
        b=OEHN040YezlAlJJj4f5vL3+wybR59Ydvb6js/gc6vUcjBn8dtpDFfNUF7N8h6KjtSB
         FAWZnn3NvpERVtpB/ZJ8l+7aEsE1a+BnSBvw/h4jf0c7clF94+fRyAHIeEXB8Oo/QikM
         f7vb/PBiRpPKLiyHvN5GcCpPVuC+U5yw+hVh1kDmIrRAGOoAS2bWTKvUGQ0mtcYr+sql
         pi5EHat7kaT252teHJhlQ4cwODQ+6X+jwIUJe853DHCID62FHbNWEQAu+JPYIkkMnOzg
         XKZE6a3r5eV3HZ0O4m+B3KrwezfB3egsGZRCRpUzHRfMJqAiTmfbZVTPL1A8GZCmk2Y/
         8IYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007912; x=1798612712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FynuyuEC9sdRHQ+9ZJdEBqYyPooNZIA35RodNnH7Lp8=;
        b=noMlZnUuLc3Ao0k8OHc7g9zl2e5epZnzbWg7g06oIAGLD30y4un9H7tfcqm9ZKJONx
         ZL7QyCqbI/AK1IxYL5XttkZRvHm8eActC1nmW7SdhXCD3ZoWrLGnJuKTAhHu/5QQDPrp
         ZRpDlLttv5SDJG8gtvpLolSk+wtVcu4KnhgbbucioVLIzNKA5Y4/TyYHRAm/gJ3tYAKe
         /0ihesx2xF7vJvH03NZprMNiLHKNvbtDBkPzFzBgxD+JuMaJIXCxF23ixRyUVCXXPAtZ
         CCRK1wc1BphYr/suNwrdaXX78Cnj/2ggahDyT8CbVno4EIOw/w/BCmmxKZ/oHOn8NgYh
         lxJw==
X-Gm-Message-State: AB4q+uFAK7yLN7OgiZYoaYxmE5g6Jch+BKfERpp+V9Ri3h7B51DRzQru
	uDoM2rcjO9pUSBYxcjq1z7AOudciW92/UqveT1+opfDlDBR3B3aBPGtFhbp2nW/0d7gwUd4pUXY
	XhBDj8gci
X-Gm-Gg: AZFdTZcKTMfLmKvzWa2L6QnaEeQH/pnt57FOACYjQkLSCcP+6hmcPGtG1a+QUfgZOqe
	OqV2PAzIY27lWE07cFqc1mkiG4YhU0zeJIeuEdJ52GyHTbakJbNmHIXNBErVA3+EFmYzaAfsMms
	jDisxK6CnOikp4RVWu6GmJQ/GgjVAhQwtCacgZsCUPqA5SHhcF0GAd0RzG6EYWYbKv3SP5Iphtf
	qCENjQZNJsHSfTPSt8dMQI/SN5Fboa2+2k/ah2RvufIhRL6fLCu0iz2ElFC3lTe0nZRZPf30g5r
	uOdlKXKkupeUMIsvxHQN3Pv+swyYhVQy/Abdejub0AsJJ6XU7XG3SmBry/s9W8cGt4wXw4l8lPo
	/UnY6w79+gXtWD0Pos1BEqonw6OL+FyF21BQMNSxkd5G50DJ3LJotYzXxfUz91J9s0uAMDma+SP
	PGOCiIJXpdhy2g2t5rOeWHKNkmhZULTMuLFRpAXkO+c3Pc8TMoVzWl3T/aQYkOVfSlG3LuIppAC
	iHtMqOtfJaD8g2n/np+jh17ealAVkHm/NqT2N3sVf5ljZwJj5xj8fJk1glN33dGFTLeVYacdy1F
	DgHVCNQ2n5Xfq1wy9yQpHI6x+pctaFJUTuTnYtbIWBZOoW8fA8yUuwY8pdzwhXFLzzZvfxOIwrR
	59Vz08GKMPKVL9aGYfoLB7LBgalIbfvXesp5I40kdfQAo5IVWgtNbP7YY84yqoQ38R8+XWoDeGP
	HkMyopJmXlZglNrMzmbe00A7kOMiK9vomr2NlfZe0nrs1vm573BVxidqPt1S00ZMeDc9hahmBop
	8zE0+UBwCL3+Wx0AR12TD4+yPEx+9gyVi/4vlx1rldBJG3CNffwuSdlr6Ps+7lDTp5bI1Z/cSI6
	WuzC2t1xlUaBLM4ldwS/ZRxlq7vz66amrGvm/fOHeh6jBxFTXMMlWpQ=
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr285877866b.26.1798007912298;
        Tue, 22 Dec 2026 22:38:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 6/6] wifi: ath11k: offload the encapsulation of multicast frames
Date: Wed, 23 Dec 2026 07:38:16 +0100
Message-ID: <231ee7757c0104ab54ac7e86a41ffaafe949655f.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223834_791261_6E8C061C 
X-CRM114-Status: GOOD (  10.49  )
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

With frame_mode=2 the multicast and broadcast frames of an access point
still get their 802.11 header in software, as ath11k does not set
IEEE80211_OFFLOAD_ENCAP_MCAST. The firmware takes them as Ethernet frames
too, and sends them with the group key of the vdev.

The group frames of a dynamic VLAN are not affected: their key is not in
the hardware, and mac80211 keeps them out of this offload.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7627df5ae5e08..5d3f97fc8420b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6987,9 +6987,11 @@ static void ath11k_mac_op_update_vif_offload(struct ieee80211_hw *hw,
 		vif->offload_flags &= ~IEEE80211_OFFLOAD_ENCAP_ENABLED;
 	}
 
-	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED &&
-	    ab->hw_params.htt_peer_map_v2)
-		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+	if (vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) {
+		vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_MCAST;
+		if (ab->hw_params.htt_peer_map_v2)
+			vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
+	}
 
 	param_id = WMI_VDEV_PARAM_RX_DECAP_TYPE;
 	if (vif->offload_flags & IEEE80211_OFFLOAD_DECAP_ENABLED)
-- 
2.53.0


