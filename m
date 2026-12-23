Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7BB60A2612
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLxgqWvO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sTzIOHvs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=; b=iLxgqWvOgzQdCi
	CyYtXeCduYwUQpdjg7F0WiqzfMRKgyjaS26DQJBSAXFvCn51WQnU9zpg0DPgR/UM+UF1CDP5wmFCH
	tU6ZAs/vUCCxBZesPUs+21V+IMxb35URAGaKcO3gqTpK9BBgU5EgGo8UO5Rntf+5HpbOPFCuZdB3r
	3sp/2DwCvdDpJLptn/k+y+9z8rnkNuyF477Eku1C5JpX3PJ5UDD5uZRNYdKBOSc5+fbu4kq4rM78S
	wyjixo0DrNbXHPcQ1GdboEGuGjj++m6Z/Chh/Px3zlsb0U5XfTcPO5f4tnfnsN9q1GDtxwMQ4yQl7
	35ygOubQcGo0ry+SHJXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMq-0000000DTrB-355a;
	Wed, 23 Dec 2026 13:26:56 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMl-0000000DTZe-3nsK
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:53 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c598f0c533fso270387866b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032410; x=1798637210; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=sTzIOHvsDTjysQaGl+iKegv9r2oVbKYtxdxGMPQ0iBFuCHodufMw7+bUXkaN7d2l/P
         DgTE7wZGeD7+PuT1vKU+ZCcmUHQoC9crKRxkwe8WhPfZMpOEipyiXNXbonX4+ZC1aIFd
         4F31dONZk2rVPJDx8HCUNl5xTbnf4AqNPbcSkWsdiX5IHFo6pqiIQDzZCJOALDSVy2bD
         ZxGlnOnBgiUPaqx5WDAimNikCWX3Us/aLI0I+cp5LsqL5CiZfHGi3LjxmV1I77us8j2r
         im0gjzKcVG/sHSohIut6n/wDlzJ/gc9A5xlbYQ/bMMHuuS2SXUJI9FiS0JN3MgeveVya
         +zHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032410; x=1798637210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=soYD5LP7i+TtxXyujwrEndxx+AmS6QJp2RufnBdfsZWFQe/7LWtA/iy16oZgUbSEMw
         ByKznRPTzSgQqbliEGkLYPcyioq3GVB0/lFPRrUyLJ5KCl0JR05+E0aFcFzusiT1rROO
         Ts4+pBYHOcdncy1M15yvwlYKYfcps24xYAirKTeH97XxuLS9OaZ/HWLX0gGX1uN7wLhV
         qhVvxNHjhyPI+rOpusyH6FyL77lXOpx7Cw0VDfBVYAVb9JoxctV3vucEetwxIgN6gf9D
         JHaYkgPm01NEeua/FvjNOuXeU3t+OXB4fNCHO3vFczu7yEd7jjj3toXW0w5LtwJxot2E
         M0/w==
X-Forwarded-Encrypted: i=1; AL+hErHEw5eSjMELwQ39UiBfYKemFofPNatkpwVdtyQhmosVi7YvlpLXrCDHbsjV30vH0y23bei4fQs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHPU9ZsnEZyQ6fiQDBYSfxmaPg7BPs9nmTaUlZmCKiFQ1e6ze9X
	uBAf2Gl+4kY5QfZYQnL0iJpFiqEG3nD5r67aA00mwfKoWCjUODR1lT8RpOMczcJndg==
X-Gm-Gg: AZFdTZfm29G/canU3prLUJAj9B3sLhTBbVOsgV6hijaxDTYETakNzoX+L3GYcdQV/6H
	vmo9xsAxv4BSQgxx6p3z5AhKBu1ctiG1Y5MgQnV3TBaiDLHm1Er2Obj9yz0BCMYq23MB6pvJJzS
	9h5NqvwvJM0ud7kpU00avnWGspW+o6rzlSOmeR8eMwVUvqmBM/VI5aIxKfGa+F4SQJJBLWFQbPB
	vb15WvLeJZ3k7qDqrQ0srU3JyQiJ8EKyEVXwLzWuLrCjV2sahemLr9W1yntOn7OLk5w5Gg4Ewlo
	8EJkQYCZFI492V16vBgmgSqFoMBKZ4vvRMnig5riBUHUIqa0HRuYvpiXZnwe1ymrp6VwCqumE0A
	f4IwYFnf9T+qcGMaCkl6xTCuNWVOCu4+5KD9+lR+7bbAkznlePrif/IosqG2Yk9/iy6XlxgkNb3
	NPIsEGMUipuWpYTIutt3hthBDjeZv3VdqQQKRWoFmToxnb7VAnGYgkn6InnsiCQNmrlhl2ectIh
	ZlOmDTyEfmB5GZ+06T/v9XtKpx5RVUdt/yCCdclzpEFHnf7wMM3SFLmfi4FhmwNxgQswMA/6l/Q
	92ZHueoQ+03lL9sZhl6lgK89eouuirE8AA4uPjk45SjzTQqrEmocyF9ffvYLrveNe2HthsI+rbR
	4xzFVc7mlSU/xPvsWkLBf74IOfYMXgWK13D6UjqeJgoDG32Cyyol3/WIowufjV2Sa7+c+Br1xkI
	bR58/ljS/AH0jgNgA3y4AVcN8djfSLvRfGQghB8c3G7RFrLEgsGDnzwZbuoaokok0+r64Z6bXM7
	XKHB8J50P7Xd7c9VKdanths5Q/xQB9NqorXhxpH6m+sO9N9VIgeGPxLhygDshBtT4uraTGwseve
	K1WGZlVRiEapNr9hHviyk+oZbxb4RdPFBgE=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c59ea7ffca3mr390300666b.13.1798032409958;
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 11/14] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:30 +0100
Message-ID: <dc96014a618b1abd49190b16bad3fadb02c66e37.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_052652_046180_A4797500 
X-CRM114-Status: UNSURE (   8.29  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 28bb578c3ff50..1d0ea8870adeb 100644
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


