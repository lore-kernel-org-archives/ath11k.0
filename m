Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079A4606A335
	for <ath11k@archiver.kernel.org>; Wed, 30 Dec 2026 10:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fwuCDnLi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M04XvBOJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=; b=fwuCDnLiGVJv9n
	ZidSy5JhbctlPGpY09w+k28qgyk2gykFrhBUr2zIM4oTdvj1iPFphahpgqfyoJfeyFperrOBYuatz
	82xjITw8jh80Y7qjGCqmWKopwtXoGoL/QoYb1duzIV/xlEx556bEemN6Vfg6Im3zoXYssORwor2eF
	E2EVQoW4cItrZxRp+pC8NOw6KetfUZ4GPervPEI6BrwYzNPC1y8pn1G1KW9cIHwqwtehvjh4PeXNb
	RMT5QwnQ6DcRXJ/eMQ+ji5HXjkrWN6Tk5TKQTCbCfRM8jlP22Qv3cQPZaPlajHvgUjnnVV5Ax3ZKH
	4tMcgA67jPX4BxhVFCwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmM-00000005OxO-3eyT;
	Wed, 30 Dec 2026 10:19:34 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmK-00000005OwU-2snS
	for ath11k@lists.infradead.org;
	Wed, 30 Dec 2026 10:19:34 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4579449a91.0
        for <ath11k@lists.infradead.org>; Wed, 30 Dec 2026 02:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625971; x=1799230771; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=;
        b=M04XvBOJ7R1R3772QUS0Dyjf9Jzg0f9cu2Msdo1VMVeOoc4REeVCsty6NIVu8u/vRX
         Bymluia5fUNSmA/IcaV99T6m1q5dkA7scu1hMiSzvZvjpNT6wDL+jy+hcgnVYetVjUeB
         KZxV1QwbJfjvMDwC1Qrr3e5JjhzGqjCqlLlNXkOOZ6VRvuRaF2OGm8tTmP4nxxzv2a1F
         92al2RB7G5qZtqV3RB+w2x41q1PRPA+vIV/+nUUqiAk1J4cxhHjNXyzbPW02PCg0wLXP
         Jyh2YM6MkBox2lylLcBsOlzdENWeongBITT8inJNasUCmQ69BC4r0iMsj2RLDPFSFrog
         /m9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625971; x=1799230771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKklnE/MlmFFwNJKVrJrttKjoh6k94Vxztz6Z5vkTJQ=;
        b=CPjsJFQ1WqsSeTwU9ydaNSf+HeThfSYxiPspfWddeHoCm9J7C7QgnVjZui+PlH78VX
         ZpM5JTe0VI+/ZMXtJ2OaWAqqWVZHj0veqjpMobnmzothExsKeplizXPdbMVxNaAqQH/B
         Zun1t8NlpYqP0TT3C6buVYRBxWAha6YO/Msune8iqMW1y4v9jpPtMfY6mSBCxYWzrw3R
         Jw3fSDcSh+NlmgfPaRV68NZXw3mhlwR2XbBJvXWmkZWOx5XluHlXcrTiwXDyicOL8URo
         Ty+qTxzB+iZbkLCP9wzHeoTvS03l3fpullAVEA7mfxk/hyEtk51T6avfKP1TrpsyLLwy
         FNig==
X-Forwarded-Encrypted: i=1; AL+hErFaB9dFtVwRpA3/DHKOsSKpu5+/C4+x3xTj+xF3URIR60Rc+7Z79jCPPg2B1dcToaaS6/5iYS0=@lists.infradead.org
X-Gm-Message-State: AB4q+uExYKxk4M0T8LSrn90C/0bJudjZ1i4+/ulNcOK22jOmIF2dMpo2
	SKGPpBa/xKiCy1vcQ1I73gt8WPQBxueQWacOqkYM9qA0jNNPmlUKbhdl
X-Gm-Gg: AZFdTZeCwPelRkyQR4mHqLjPDS2o7O/E6q8DwiDExhmLgrZ+QQ0m9c34WgZQWcS092E
	u3/CxSaqJDRjlHYjvM948aU6XncHyL5CpT8GkfpKveUPajcjmt7d4PHkaIC6RVpVdKzpMBFm1vv
	fq5f7iGorhzM2m8E9R5HpC+JrKUTpM5jZorMnUIE0n9tx7mNYHDcd7fReM2xfBNcW6Cv7RwO4Yl
	FJ/tBrPPPUPLfnPjAdFRY4iN6hPFoGiff+GdP9+jFLLjFgCZEKa99TupwZl03cXezvgwcxJnSIw
	jA4VEvo2FnzmgBYtMg1v925FNyqBo6pxERI4tPNHJXXRyFzvKoreTJShLV6PR0WRoiV59WJKNcn
	N7IrFGSwVPAigdTYQlU5gdsALGmTHDMgyWSbObHij6Nn5h3yJoHFvaOUZwllQXw8JzVLTeB5lQF
	qCsS2lLFVRMz2Z6cZD9u02ekpvr0KGCSW+Ys15EB7kerxP2SXbjjWiaotn/onDVXgqYeOD6TESH
	fDiU3faubMCvCZ9NVJFRyALKIn90DV6YRwiOekll5a+pMRkLezk94Fggrdy6iqJuv6xLknbyDwP
	tN8aCqcZF84pNNZsO1bPla8+aJIaJe/kc/ZQpiByGRDLgUN1tIUyfvYldDRIgWn9Woq7REx4lLN
	Mt2iqKVCoBYR1OXwDl/Zz35F/0sdXCAoN1zqGLgJpr+J7zw==
X-Received: by 2002:a17:90a:4c84:b0:3bb:c564:ce9f with SMTP id 98e67ed59e1d1-3bbc564d09fmr14389461a91.35.1798625971391;
        Wed, 30 Dec 2026 02:19:31 -0800 (PST)
Received: from CHARIZARD.lan ([103.77.239.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm27971763a91.0.2026.12.30.02.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:19:31 -0800 (PST)
From: Sahil Bakshi <sahilbakshi2001@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Sahil Bakshi <sahilbakshi2001@gmail.com>
Subject: Re: [PATCH] wifi: ath11k: use private page frag caches for RXDMA rings
Date: Wed, 30 Dec 2026 10:15:51 +0000
Message-ID: <20261230101551.1120-1-sahilbakshi2001@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
References: <20261213141410.5376-1-sahilbakshi2001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_021932_734092_95814422 
X-CRM114-Status: UNSURE (   5.96  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff, Baochen, Rameshkumar,

Gentle ping on this patch (adding Baochen and Rameshkumar to Cc).

This fixes long-term RXDMA page-frag memory retention / OOM on 512 MiB
ath11k devices by giving each dp_rxdma_ring its own page_frag_cache
(and switching empty-skb alignment from no-op skb_pull() to
skb_reserve()). On IPQ9574 + QCN9074 (JioRouter AX6000 JIDU6411,
MemTotal ~444 MB), MemAvailable improved by +67.8 MB under active
2.4/5 GHz traffic with 0 RX overflows or TX failures.

OpenWrt users have also reported multi-week stability on IPQ8074 and
IPQ6018 with the earlier version of this patch (including 69-day runs
on 4x MX4200v2 in https://github.com/openwrt/openwrt/pull/24254 and
a 21-day run on MX4200v1 in
https://github.com/openwrt/openwrt/pull/27477).

Happy to respin or run any extra tests you'd like.

Thanks,
Sahil

