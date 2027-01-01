Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203FF606A697
	for <ath11k@archiver.kernel.org>; Fri,  1 Jan 2027 00:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bh5sKwas;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBR3Tk6+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=; b=Bh5sKwasTWyzGm
	BHvIXazYe32SK2Nx+i5clLBWv13s+aiEVmvXf+tPpNz5wqd/BXTkMn3nGip+sKmczp8TfZz+WPexA
	gTpO8+Tvfhuzk+zw/PEA1kFF+cbie3ZBcG9bU5vsRhWAepqiGAqSMN4ivJoQdvpKAlcwMDiLmXJry
	2UdPdvgDJ+aIzsCF++c+UD9gzupiUgzE34taeGrT28YvUQko7ULrGxxT4n37kzR0HBXiJANPkTKE+
	N/8I0iMX+KV0XOxrWTlxodqZHzGqj9qaoQVOxqVLiL9yqwgAfz4eTUKT+UbETGz29tJoSFXYPoVPI
	/J679myNASsU6beFpmqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQfn-00000000kpZ-1i0D;
	Fri, 01 Jan 2027 00:39:11 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQfl-00000000knY-0tX0
	for ath11k@lists.infradead.org;
	Fri, 01 Jan 2027 00:39:10 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso72091905e9.3
        for <ath11k@lists.infradead.org>; Thu, 31 Dec 2026 16:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763947; x=1799368747; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=LBR3Tk6+mwoYSevNysHG6NGaKyV8j5OfnZR1kX+bQMAAQkwJpV1Viz/jT5OA/jYqLW
         deqTlHr+xiDRON+I4nzUXIJ80O2LWgqdQouLiaV+dm4mZVlX/59007jmaH3MidlDE5p9
         Lx2rhKE9tYqzdV3NeWTW+ro9hLfmGdAejxCcgkyfZeLy3kefytFM8HpZRVnYlKHkn39b
         6uAXcP03Y3pF7G/5AqTni6/5w8/f/dLK9gIqsUIao6qglckQsxbhiUqeRUdYIqBnv4TF
         3t6qmXN7cWrzzfEedtSkHcmrwxUWdcpkV3CtwJKDJcGof/V6ysPun1nD5y0XCLD4Swhr
         vJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763947; x=1799368747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=bFZUpEAm/bl+1lyIOOM+ybZU7F48nFnDT5OugvptWrR8eqfrGAFmuQLuvj1EEuPmdI
         sTT45U2GvDisnoliYEV+5q93I5Hyehx0GmpKiQ2ShPFCjEeNarjnOTAVxr4qEpUqKksm
         2vycZbsnge88BKm3XPMo2pnS6zXmCQqZR86eLwFqQCNdsX0k5lkJW8WJP8RjPPFCc2Vh
         3CCS2OcGEQJ6sF75XgS8d4kM9ynidLGlKGrQH0FooQjfDGmSoVWGDPtaSZDB/UCNVRz5
         GuAdxQEVUkHkF3w8j1MOr4sbU4m21lIOBrbZfbD/0rAAtwg3sHSOL5yhfqHHjeeUHm8a
         reiQ==
X-Forwarded-Encrypted: i=1; AL+hErEBJHxnJNmLyrvGMXbZ1YhCTc0zwfL2ARO9ybzaA4LCBFe3qK6uEH3E768bkSHH32El0taAS6I=@lists.infradead.org
X-Gm-Message-State: AB4q+uHLnsNVmdyr2Va5Ocg9Mcod8bc6x+12XcloYJiGlzpJ/kZeH7GJ
	vWOax6kk4hjJO4LtgstLE08Ce4a8cZ/rG2fJCn2JI+bRhMTnEz2f8ev9
X-Gm-Gg: AZFdTZdZq2pKehowGPZAE/fL2QAnl7VdMMppVeQlOddVfrHrX+9J0ULsmzfoOyTtBOj
	m52PF9IYuhEe0CEVsEdvkhLfEfWsZdtG5xRDpVd3g15gPIdSjbFu52ypYxQJTSEeD5W99i4cIW+
	2vIstB6zfpWEhUtE0HvNAoEwJW8O7Q+phXBbg2HyEErrtOqd7cB1qfkfrPb+QPY5t5DamcCs/dA
	B2cc1aF5yNeaBp5q5wixy8VdS9Gaw1bqUjxpvxSsKBWgH6oVDL5xtnTF3HcGwvUxOTwSpgfBvXW
	da85f14xB6GICpPcoWHSfZphVQflfQo2cr5Pb5BFRFgv0mgqQGNN+lJOXkkIiwV0lziBj7do1Kr
	6HqWE446S0poAzJ/ifg9wikHDSoMQBwDwaQXnUTctSayV2H/paEGJeENhPL2ddhAH3NXbc2X3UG
	uPmlK0toYv1FuYvXxAcUCDn2AGjfFF8EoABJatQAr5weG1QQhLEZ/XhnQ1Sn01pbBlwiyMWh6py
	FrazwHnBfv3/icj2u2Pv8UKhHvWO/HlVKCVHn3xWRNxWw7QIdz+U6ub+HEZti3Wf2WpcT4OvqHL
	ArTK2OZb8FnVM0YCaIBTyyIqgnZrtRyD13rM3x+7JMQw0+q3u+UdL2NbO0CYJIQJ4+o8gu2Irus
	=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr533475945e9.22.1798763947236;
        Thu, 31 Dec 2026 16:39:07 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH RESEND 1/2] wifi: ath11k: Fix the tailroom check when reassembling RX fragments
Date: Fri,  1 Jan 2027 03:39:03 +0300
Message-ID: <20270101-ath-defrag-tailroom-v1-1-b3a4af0e74bb@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763848; l=2102; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=OtcVBshk7NnGPBy60JrjLIMoX01u54w0OazPiTapzK8=; b=5beAIv/98DgXVb1bSxIK9iIoL8K0XGBxYdG0aSXiXWqQw6Z047qrAxbzvVxRx6Gf6MFFTKfWH DcFogeUTfcaAGxwRNZ++YutKgFaEYDNVMp39fviP+c79f/SY+IE/Lna
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_163909_260317_61635859 
X-CRM114-Status: GOOD (  13.88  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_h_defrag() expands the first fragment when

	msdu_len > DP_RX_BUFFER_SIZE + skb_tailroom(first_frag)

and then appends the other fragments to it with skb_put_data().
msdu_len is the length of all fragments, the first one included, so
what has to fit in the tailroom is msdu_len - first_frag->len. The
check instead allows for an extra DP_RX_BUFFER_SIZE (2048) bytes that
are not there: below the threshold nothing is expanded, and above it the
expansion is still short by DP_RX_BUFFER_SIZE - first_frag->len.

So once the appended fragments need more than the tailroom of the first
RX buffer, about 2 KB with a short first fragment, skb_put_data() runs
past the end of first_frag and hits skb_over_panic(), unless allocator
rounding happens to leave enough slack. For example, a short first
fragment followed by two fragments of about 1200 bytes each: every
fragment fits in its own RX buffer, but the reassembled MSDU doesn't.
The fragment sizes are chosen by the transmitter, i.e. the associated
station in AP mode or the AP in station mode.

Compute the missing room from what is actually appended.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343..73e6c4e204 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3387,7 +3387,8 @@ static int ath11k_dp_rx_h_defrag(struct ath11k *ar,
 		msdu_len += skb->len;
 	}
 
-	extra_space = msdu_len - (DP_RX_BUFFER_SIZE + skb_tailroom(first_frag));
+	/* msdu_len includes first_frag, which is already in place */
+	extra_space = msdu_len - first_frag->len - skb_tailroom(first_frag);
 	if (extra_space > 0 &&
 	    (pskb_expand_head(first_frag, 0, extra_space, GFP_ATOMIC) < 0))
 		return -ENOMEM;

-- 
2.98.0


