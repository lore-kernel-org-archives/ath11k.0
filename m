Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C6606A332
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZPbhDY0x;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q0oAtA4p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=; b=ZPbhDY0xZzSRYj
	bAg1CAjkfcqlTAIR/iXFuXnq+pXerB79gqTBlx2BrpQGMW+3E6ldA4wVOTdbHZeG/FmFFxi4U4v6n
	mQ9mhZop6lnQ8BgMnB00Erb1Kcacz9tTEQBmhMWDpRre/IQekQAVYlugtID7JWz+hGubCYRe7E8Ti
	3rmdrct2FN52jSGX4Oc6IepCdk6mM30NpEx+kTGFHUi/egWeMFHEJQz4sxEnLlyqQtXCboQTcn3eR
	6RJTPMqdVJx9SdVr7ZCXIxUI2ZEH60Ja/AKa0WduDkfN6tUIOKQf6+xjrd9CZPvm9ZLIvv2Y4dynd
	DyiI7gCyFOh59Mm9P38Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWP-00000002HCw-1ubQ;
	Fri, 18 Dec 2026 11:53:13 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWE-00000002GtZ-45IN
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:04 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5198302d38so300779266b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 03:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594781; x=1798199581; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=q0oAtA4p9UqZxrnBG8ZHUF5MhmkYZLMzukm0ZwxLMJv15POeR8Q5xGBoAgpNFuv318
         gMtIu9F1RTlNK6Zh5IM6AXCQgV4Gyh9UYYE8DAR5sb5xCvOjQkm52L0yY/Peps+8FhoD
         D1eohJXydJsoL7h5kBlhOJTb9x1pPD4h36Hxno+1guABBr2hQD8k24RciK90zQ81pipA
         QREpSl8ZyYxBr+WecT6df8KrsqIL4l+om46w8t0NB+WO9M1HBKhzVHuwtJ2s34Zrb6aS
         5wud/+uhFS71jlpsxwR9mXROnVcSgkJvhzqY5Y3x4kFfQNm9MvMQ4bQi9aG/lRURguk4
         kXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594781; x=1798199581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVvJvl4tV4/ND0O1VrGNkXCGOML4yvWsDWqbNsx6Ve4=;
        b=ErPaP3o3dMXKZls/ESR0Qgch0ZMZbqoVpTa/E6K47nK/C3rUyMlo845Y+CdI+kQu0r
         FUUavf3859rmnZAa1SepHmdJqupGeF9K7v9KJqI5kuLX4Va+0A5t7m+y3joW/D5wNsMZ
         7utu5gMqzf0sJgOVGQ4EXLC00D5KOwNzKT/FX/WBme+OuHCc0tbdQ80ieZjj8b1DP1Yc
         eD5HIGw1+5NjBVPVY1sxkZX2rZFKFUk37ZazmnsS97KjXPaFsaWeJUgAfueLXJbrDLp4
         8uJfU+LCBcTQ0vxtOkgEISUO3u0rVWklkZ5IBa27XryBjmocnk8X6NkXNfswQlfZba7+
         OIOw==
X-Forwarded-Encrypted: i=1; AL+hErExb4ThebjpIj5VXGwsBuRHUtIC4f3RvpArRNRFmeVlYAojqDGeLfHLaO0uz2MptALk4m3f+/U=@lists.infradead.org
X-Gm-Message-State: AB4q+uF3BZBkbfZZ63P1ahRw+vOXUAdGQLYkRYiP2GD7318SuL1Lhf8f
	N9t5Axetlrrb9PGJg5MRpGrVa0iAkeEDnUS59HLO3aJkQg1SiY8GYEIfSon+IoaiBw==
X-Gm-Gg: AZFdTZdrjQjJB52aZG7ag+O0ZAefTjwkuw1RymGsMU/lq49+zl/gbzf50mWICQz7gab
	BfIsr/v2J6gONKIqkSi55odbEgG5UJtamlqKNLCbVJFFhsQMU3WeQvYD5hIPtCbh+caPmu9PD6Z
	ZHlm86uYhNQCGnOrOn7r1AgXEsYjV5oISO86HeKxzY+L2fcqQFyfJ0xy2nBi/lvo+nXl1tdhvZs
	QEJX/YqiXTLKkMX0AzPBHR8fkyG0luiqHmp81nxkmRKsc8ze+IviRTcSm1z0DRj8cCbr5UylKYU
	6T1Z0pJW+NPtaQwYZ0RwVbOt+T5BIxurKUVO5L0vPelNjD1KMAWBOlNgG5p9mWnFveb2awjK9ud
	7QWQKgrWYyZwtZmRrvkesHXKPdAwNpvDX4nsldfO/g8cKFIJKMhDKCKJ88H/1/xVCsaQSfrSBEd
	FIQZxhgDylBOhnS7OO0OFryYw9exdjgJcs15rGKNQu+zFIfGh5aYHJLmFtc76s9gqljnzux04f8
	Y91R6qEvKRId5//gLpdxunFeHhU4c5xWFB8czCNfrR9GqmZtV4OWAjU7UHIt/qHDha+LzUHdjnE
	d86iYwlrrYuVJ/E2qSfEcqLsknaSEm21T2+qZpv++/2cLyjNBU3lAiSGhtWa76V8SzwDYqugY6r
	/gK9/lBG//XqHVeYwV19X2GfDlDtc0s27/dv48w7Xy66gg6+JOQzqZG8mqNZt+fz7AFffd4cNai
	3bCaNqik7Y+0GWGm5n1AZ9tQy7awQQXJu+fBbUA3dDl9Hrr0f/IaccFLHF6xyDZuw8AwSNWJquj
	cWWWOWswb0LfHeCMOUoLdlqb1yNAHF66V887quInzs25PMLfWufp6PpGXLkcndxl3NmW/NhMLLQ
	i3VNUzSJzBMyR56WMa66B056x0onJZfRaT4=
X-Received: by 2002:a17:907:3d4a:b0:c52:4214:1de with SMTP id a640c23a62f3a-c56a3785b6dmr360614766b.45.1797594780996;
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:53:00 -0800 (PST)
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
Subject: [PATCH ath-next 8/8] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:51 +0100
Message-ID: <20261218115251.1475297-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035303_088084_C6352303 
X-CRM114-Status: UNSURE (   8.05  )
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

ath12k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and does nothing else. The completion handler has
already returned the TX descriptor to the free list, so nothing frees
the frame later: it stays DMA mapped, is never freed, and keeps its
count in num_tx_pending, so a flush waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
DROP, TTL, REINJ, INSPECT and VDEVID_MISMATCH. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro) frees the
descriptor for every status other than the ones it handles, and treats
MEC_NOTIFY alone as a notification that does not release the buffer.
Free the buffer as for those statuses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index d1c9ddcc0d1c1..ed5f9cd0977a2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -618,6 +618,7 @@ ath12k_dp_tx_process_htt_tx_complete(struct ath12k_dp *dp, void *desc,
 		break;
 	default:
 		ath12k_warn(dp->ab, "Unknown htt tx status %d\n", htt_status);
+		ath12k_dp_tx_free_txbuf(dp, tx_ring, desc_params);
 		break;
 	}
 }
-- 
2.53.0


