Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDDB606A337
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i8lhL26h;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yf/XHLA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=; b=i8lhL26hecmx3N
	/oyAD+4F7HoNECSTjYaVjTHkCfMTarHo2JBY2T3LAB/fb6uzUT4nEYjtsmp+S2OjL73utJNjBdZUE
	drm6mrDSJdv4zWXrRKpBdtg3OUdy4SoQ7mEhaRyy98m2FRG1r1H0y0+zstBnjqFy6as2ajAmPLDIo
	rjayHp2+gmdgv5Jj6lGVAFwTMCtD1dHUKY2dWFaoVSC2GzIpCW9ZZ+DLiKSeC/ZNu6vg1wkmU8EdY
	bny2Z5cBqxww/Pe0PWX3GDhV1qBrOS6mkzf51cwWeZ3VnihGCwyniXIOoLpcWwQRSR1ztjCLilk1i
	FRlgesrkkvelkPjATINQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbC-0000000C06P-41pL;
	Wed, 23 Dec 2026 03:01:06 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbA-0000000C00O-38V3
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:06 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c59a3761303so230316366b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994863; x=1798599663; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=yf/XHLA6Mfyliioka47hM8v1ukHBq2T9rPlmURYTZs3IbKHx4eo5CIf/2IXjxUjHJ5
         byxKOZJOPr/3B2um9kne9ehQe6Q0w4chpYHAyebawR+o+Lqof7PlI7oLRmp85xo7MPJd
         Z1Ql91Qhsr7tS8lK3f4EcvBhWL06VLgCB2/VIWKNpKzUkoNKCQJsBRhsE5Cqor0eb5oy
         0Q7EDlkBOvlWTt2ECKsyYZsA4r7RyK8i4WfFlaknQ7tVCAfvp6yexNYwGd9D5q249vAd
         ZjAVDfmTVjZIvD0n1WLTskGOtGozYJZ78WvKK5xhYzDkbeiKa/BsCmAAK9nwWGDcqSU9
         DEcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994863; x=1798599663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=s2+oEa0vgipNUbR6lOm3NUKK/j029xZut1c7aWmEieDjkc6mZHx6ZLIfffIsd2beoz
         Xfs4IFJ17JZTHeSJBUCrFSV8BE7F2lGVroDN36I5jO5O6ALnj6zQSS3Eh17X8+hlJ5br
         ZxpgrqgE9KngwCs9cvaF4QHrM2BiWmGSPLUPRhCYCoX7h3Y/LYctB+M8mVOplCcHdqeU
         0amSc5aLosz9WZHKvHHGre80yA1VT/tv9RVXu5Lpon3RkQolZn9PLr1MTeWHfe4w9bBe
         GGE3KfC2zpIxrxnimGB5vg45vSzeFAbHibxNDxGUnjCOa/M4zBPxJeKc79jXZSll/vma
         4REA==
X-Forwarded-Encrypted: i=1; AL+hErF1qEz2416ZVjtyY+DqBNuaUwHOTeYtH/+PiQ/ScxG1k0f7E8EyysFLROPt9U3+2xUWY9AuCe0=@lists.infradead.org
X-Gm-Message-State: AB4q+uE04TZEneBHCo+PZ4sE4Sn7lgp4N2KkJMNFR6HXgIXazpOSOMbi
	qf5oMOFZ2dwXSKI+sKM6BOII8JR0S0U+MehTjZ98lM134DvUGLO62WltdGyN7hA8iQ==
X-Gm-Gg: AZFdTZf0o+pxuVFKcvYryUs2XucmKUVW6rQ3cOTOkKLbyGrFFLOxWZiLY8WTxVGBP86
	ASpeQhqFf8OZ6iMK3O07Suw849ku18QbqjtPhp5ylfw09g3FGd7nRnKhW4go2fSHrpd83W06qKK
	GgE0l2gUzAQsquWGqEw37Xu8WTMRlv8NRx6j9pHqzzuJuXLNd82QTfV6/0alrQ+dHI91n9k4vWw
	EIBRWn/i8yby0xFV7+WS0wSsFFE2B/hVEZKewgEZr4JwxEwd49KLHfeuQR01eQ0KeKSuu1bhHPe
	fHHLY2G9IyahJDT31V9f073KzfB46OY1KLi2kEQ+Va7QuENXIJ6tR/soF6d08x+Ws4DYo2TAV8t
	rqr6LStn4g1fvxH0DvU8t3WFzBLd4zKko3SBNaQ/8PSCrol7c09w1768mBOeGtcDM13bpCP0tZN
	D6DmkG1O7QjF6LbjdVD6QvpjItEE+e30w9mwREiFHxC1PGPzi24PnEqxpilmR40qGAtRmd1Wf3k
	Ir5WIVhBA5xoJL1v4PCoXGkQAwGKkBT0kj9N2a35ZIPr+ftwbcydF5F+MrNXNzSyv7edw6e4cSd
	xpYW8K7lDC6OF97cZQ2eX/YvwJyqsCz24OMdMen7zxTOUpqoNGPYEz8pexYH1jxahExASg+ekDi
	O9/3NiYwOcZikNebMDtY8f4AOMiBPZig5zcu818tflYOIS8OfOob++XUM6OGNOyHhuggQL+2ybY
	siUkFCWZj24WZ2n2uDNE8mdQuBgp71pYIS3Gdd98HOUCp/8D9DxP1YGxB1Gv86jsezLB0ywK1JA
	OUc33MvfyAJSLpWp+0FBlHYuNCNAVBSXKktn/rpGBqNJ1o/uiHesFNLm9iVG/B6tFOn0GBciLjV
	4v0lPSF8V0q5dOgwmf18TTIUdFNtmptG0A==
X-Received: by 2002:a17:907:3f09:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c59ea804372mr242256866b.18.1797994862573;
        Tue, 22 Dec 2026 19:01:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:01 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:38 +0100
Message-ID: <17dd5d8aa5cba7395b13176c608af28eb057a85c.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190104_807902_5EB85E22 
X-CRM114-Status: GOOD (  10.44  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k uses one ieee80211_rx_status for all MSDUs of a REO reap, and does
not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU behind a unicast
one would reach mac80211 with RX_FLAG_PN_VALIDATED, although the hardware
checks the PN of unicast frames only, and mac80211 would skip the replay
check.

IPQ8074 with firmware WLAN.HK.2.12-01460 is not affected: it releases
group-addressed MSDUs through the REO error path, where each of them gets a
status of its own.

Clear the three flags with the others.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c5ba68a233522..b1d39120b428f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2384,7 +2384,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & DP_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


