Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CDE606A31F
	for <ath11k@archiver.kernel.org>; Wed, 30 Dec 2026 10:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ilGV3CRo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFpZSw3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=; b=ilGV3CRowkoW6P
	hiOKgrnTSeZ4odExsBXtXHdroR5fRmhNc1uTtwANyvAHqep6LJW5yPufTLrVp0aU/qn6/96qNd2aT
	6qJRAFqmyy1Wu6dfgTdjcNrR5VKtmhJejco2ZtLorBw7AQhWTKBFvIqEnP0M2toYp96epGLwue4z5
	vlHjInGr5vokSaSPlWlA0Etj5gFWid905fWuLi+VR5nYRN6SGyZpQhaXHi97NGY4xzlV7NhcU/We5
	bP7UuayAQ93guBvRQf8/v/ZUZd2WEBhvrhW8jwC/IxN9WBcjZSgH/Y7Lohy66K4CmbPK4gUSxK696
	s6KXVG2mOqksEpCqZ+3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmi-00000005P3K-458P;
	Wed, 30 Dec 2026 10:19:56 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmf-00000005P2G-0yeq
	for ath11k@lists.infradead.org;
	Wed, 30 Dec 2026 10:19:55 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2283018a12.3
        for <ath11k@lists.infradead.org>; Wed, 30 Dec 2026 02:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625992; x=1799230792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=;
        b=rFpZSw3DQrajPn/FGek0nE9tsVvMWFBYz8GgV32bQZysJmJALylUVobATUJNackCRm
         YfzEFOt02DSyoXiQGOf1N+RkuJ9IyAABZlJ6SLGTp5rnIxWbZt29M2ioozIGHMzz3kjU
         Xlt9OcuKZXTxJ2Lr0KcyGpBFA2OETrmY6aYs3pJRW0/O6HJHp7PaQO09kE+Ljegh8OBH
         UWxykCrlowY/A0fI20R1ScVJTKEBt+u9Ts+2c94adL6zeKYrcbbd8K04rnyyqNu46jdn
         Y9mgwT931DFejQWFg/U5Bzttyc+uC7TuCGtj9PSnxq6Q0JF08XWc2EM2tzY93uM6IVuT
         pO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625992; x=1799230792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LmastRD93PXfCW73ZVUA6X4BPinP+ykwG+p0m/iNdgk=;
        b=sW58hpkEHTAASFrx8n25ueHpOh/exeJJad6bj0PcfDc2fcQP6M2VsmxO54FnJ/yE/D
         lJH87rI5219UpjpRLvlXzho5yxIVk9VR7XzWic6JN253NLwvOjV5c002CKdiMM8Nqeu8
         gAWF5N6CNn3REMzCuhLlHhGLCzS0Ai1qFhHCeGYtWu5MCpdInulOPPC7dPTEubTtY1kl
         J1hAyNtTs6XPORXypYHo2uPboHK0m5fNvoUwqXc/FHl1ScXfxaudhXNaCXPQcSPEWgNM
         go04nmZ5POrTgfaq22WnxAZAae7lFD6ObDExCXWkHcam/K/9mFCB+fWHA9qoRSZwNeL+
         1nlg==
X-Forwarded-Encrypted: i=1; AL+hErHHHx7muSySqHbQCmdf5Rrcw++B5wxt200EwjYkTvOJ43kPkeBqPrrMtt3vgWxQziz0miexIpY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHcQ+BaSTvlz9Js923GDyxFYvi/uNbTkkSWeTiy26jVCun0uLhd
	wRkbSac24BH5c1Kg/OiZepa2Bv/1o7BZS6w7TAbkPhEpMH3iW5kkg3Je
X-Gm-Gg: AZFdTZdUrem514wD/Y7jSTCZnWHh/cBfg1H/EW9iG085KXDFWSdMbdbhBHmGaMtNqaK
	ZGLx0bhlFpykKsteFRx+P9YOVyAJu8h7k0H81g6h6K2gyQB3bJDF/dW3FJDau0/y8S/aj6Z47XJ
	Hq+VDAQ7yvTVbpo/tvKvnh2Q14KMsMkgtLL10Kq3CKcjsBCIgHZ0MZFViBfxmTmPYebS7sPG1pM
	nwL1GnFCcL9TPl+vOY7psXKQyWnYV4jQfaztBcwFZ4qRxVkm2GrP5rVpYu2erMrj9v3wWiHl4YM
	O1U/dK8078Z95YyhPdwLQsMwO01RpiwEoHEQ6EqQAE7akm6C8yXdGY4Cbg1A1QaSbv/WqTCSuRX
	EJ6z3YUFlDg47pqiSB2BjYR0QJmXaPpLUtFp/QUY9nh+aEpY5Hi3JWbVJB4TX0P5NHCrppX1DR9
	08ggR3zMyajglYuphg/oZcH5+o75pq0qlqGjf5IHFjTuwUHvgvHoa6Wm54Ndqo1rP1Q6Dly1bMl
	05nRyQEnk0pvZg2XtTUuCdQ+hENoI5ZgO+LydcmC5f3tKQdm8YKPnJJwuT/RrWLMX4PkvqrOM6C
	R/SOg+nGR2BcWrg2GQP/SOprf43gdJC/JHSJpGyfiTlDSSYqLpQuqspiFWybkVgGI1izVAnFTIt
	86lJ3l6XusKhlaRrC2iQlrbEEx9JFDjECMKDBJF0YpSoE7PRALH/tYPRpTb1JGEOwK0M=
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr20035195a91.8.1798625992269;
        Wed, 30 Dec 2026 02:19:52 -0800 (PST)
Received: from CHARIZARD.lan ([103.77.239.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm54142080a91.13.2026.12.30.02.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:19:52 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: Re: [PATCH v2] wifi: ath11k: allocate RXDMA monitor buffers lazily
Date: Wed, 30 Dec 2026 10:19:39 +0000
Message-ID: <20261230101939.1150-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213161045.5595-1-sahilbakshi2001@gmail.com>
References: <20261213141136.5316-1-sahilbakshi2001@gmail.com> <20261213161045.5595-1-sahilbakshi2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_021953_287611_CA81F7B4 
X-CRM114-Status: UNSURE (   5.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff, Baochen, Rameshkumar,

Gentle ping on v2 of this patch (adding Baochen and Rameshkumar to Cc).

It defers populating rxdma_mon_buf_ring (4096 RX skbs per radio when
rxdma1_enable is set) until monitor mode is actually started in
ath11k_dp_tx_htt_monitor_mode_ring_config(). Buffers are reused across
stop/start cycles and freed at pdev teardown to avoid NAPI/DMA races.

Tested on IPQ9574 + QCN9074 (with full_monitor_mode): saves ~36.8 MB
idle MemAvailable when monitor mode is unused, and passed monitor
start -> stop -> restart capture cycles on both radios with 0 RXDMA
overflows and clean dmesg.

Happy to respin if you'd like any changes.

Thanks,
Sahil

