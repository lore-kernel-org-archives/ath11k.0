Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9073606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqwO6U8i;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vwmJ6Ejf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=; b=wqwO6U8i0mJN8w
	ZkWRaeL5eo/1M5g3L50VrOirZoN3QAEQkGj5bZLrIvunlDRJYlQhjHbIDKRs6pR5pRs/4akC5KYAz
	zpQxBy2LwThaID5jhe7bEIxymtKCgg5bCi5UuEnCjKisI4MY9zKWRN11FV62Mnw33nzf6iR4FXjzK
	Fm8buCfNAYjBJb4mqcZ5BHa6HXjpEdFo25MCJdLXiGum53qsWIyzWKBVm49qD8j0dGhNM8ZpHKfHp
	MbgQmAsxvTi9Faw4/A99TKpnEcLVipEpZIxXKX6/HIMMAHs3S6dNwXZrNMjqh075Q8IfMcO2gMS45
	Mm8W6dk9mEGjYEFdt4xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg85r-0000000BgYf-3cIy;
	Tue, 22 Dec 2026 22:12:28 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg85p-0000000BgY7-0nEw
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:12:26 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c526cd606f0so184502266b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977543; x=1798582343; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=vwmJ6EjfY21MNUF1hXeQYSHMKDkum+8Mg3xFxEjJsB51ofQ0zQ98WJxMfp7OU+Wy1u
         QF5ml6PgVBKhJJvZn+DBjbLUKzVmQwagI42ib1BcvnLQaS8v8Wuc6q26wrxC3PKXyaZx
         MQgp7CLo2pjLVlEiqxMX4/xaDGiGkeyd+rGNX/7xPnO+S5YAKLkRpLlJYAsp+Em2Dw2x
         vR+AhBVRYdLo9MqPyeJ44/2KuO505XKAWdBqzmxkkmXKPIZCvn+HxmthGnXphACgCO7A
         zbq3ExPuYjOgTjT1/7kPgCh+God/E8+hq0gMC/g6Q3mwtMPC2rtmwVgP0A2dMwKH8uEq
         goEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977543; x=1798582343;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmkbW9n0neOFWmfSrtMF56Hhdy5/LMpiEwnDBVHNWHo=;
        b=MbA5cClRL8zw72yyfZbhVwHXOoknl0BlJOYY/+ghBsQMHu3W7JAf71E+ExTS4mALNm
         YEV5m0gwIMYzVPF8ITiNyFqAfvfRrhBsih0rymI4hm6Na9/yFkH1PSMh7oJe0OtPCFGi
         vIfAm27Ctx9O4Jx6scmYw2qLiRDasRfCpnuhSttC5ls4CzPf8YBDegJ0FV2Sqkz/FsKB
         yzidrd6cx/Ggtm+ljyqc9HPf51EnciVJaim0NIU5rYC+eddt2ykcp5hyBfnn3EHb0Dm4
         PSsWYCtir8hV2DPvP42k7GIKmblfn0MLLtNLTYnIaj1E7imOq0rNJdMQKFBtub2fGX3y
         Dr8w==
X-Forwarded-Encrypted: i=1; AL+hErEpL3esj1zMCZZu6r0RurWm1MbNNuDR+BxLtPO2qTKdAJrfGwgd0DoGId/VqXvYQjwdZLz3oh8=@lists.infradead.org
X-Gm-Message-State: AB4q+uF9G8sL59pyYlmiSwdBe1EDQw0lfSGmijNHOH09COU+QZB7llHx
	No/nIVKMLryGEtY+RLczOte9ekts8MXk0WUmpCEoZKmOsf+NYA7/lt6mH0ryo3cmyw==
X-Gm-Gg: AZFdTZfMv0uso09HJ/ijfxODR1o19bUu/1OHZL4Hp2+OC7G+otqZgf66DBjOPNk8z2Y
	Aog6WRz250zsKETLZspsO8WC4+k1o7oz3uznpN/uw5mBfn71VF+NXiCyY+0ABjOH9jJ+D8Q4ckT
	PYBJobGApU24F4xHapSpLfku0uZauow6I2aoiInkQ6qGYFRT0/GLsjHsPnzZO6TadEwVPp73Sn1
	PnDu52OgUTj9iu+5w3pDDiHBYq6ZIeROEcWMRrLRrQaFP0Uoagc8QCRIYvyPR9C4+1KpRKNd/YG
	gabj08ioj0rjQ4Pa7pmzXKUInGscJauqQOCLCjqkEgMz8lbQW5pM+DSXNAWV0vX6EcYW0q0JHbe
	KFJVAeCdv85Cll1Yg7IzXvbzf/Ae+jiw/9noOJC6IWC3kkbvd/2r1yR1s05U9N7BiNEJMDt4Z5i
	3OCXi/YiMoe0b5l2cV9pWC6MAImpii+/QlbZIGpJSqsCW0DXptXde2bVANWGaqOJ0fqEX/uHs8W
	jvom26QVNafIQJai6PdZchGYlRtTiAYF5GB2zHvxZGoA4ub3unOYv8iIKGXrE/1dbBJcMdQgDhx
	M8bHMffd3skEzb+iwzqgh3H1/AlyMgv2RrYpRb957Tw61Rtfy+Dw8VjxJ2i4F0i7pXHHT9++pKa
	sgVTEBjU4Qba2Dj1QYmXZM4tWwZhQuOrpqYmL99V5lt0tuv8PQ5Gk9uPqyPg6iJXqj/5B3iiPX1
	+nFgx4YEn1mDz3vEVvfPNtiBZiyZ0IfgWQia6V55PYDe7+fmUjPvx269NQduhEZafinLpWGARnO
	azkGwTBHN9foc7fKR7QsJK18kA+407dVpXmftJZ9AnDlGmTFSQGFB/7VL1fMmC4y3qnZARxANzB
	O5Z4HE1Kr3Aq2p/Wk2pe+pueHDoraxk=
X-Received: by 2002:a17:907:3f8d:b0:c55:d76e:92be with SMTP id a640c23a62f3a-c59ea807713mr233614066b.19.1797977543249;
        Tue, 22 Dec 2026 14:12:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f593dsm280877166b.43.2026.12.22.14.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:12:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: johannes@sipsolutions.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robimarko@gmail.com,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 23:12:21 +0100
Message-ID: <20261222221221.3299031-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-3-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de> <20261222212954.1594349-3-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141225_240918_5372B65D 
X-CRM114-Status: UNSURE (   6.92  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 22:29:54 +0100, Julius Bairaktaris wrote:
> +	if (cell_len > ab->hw_params.fw.board_size) {

Please skip this version. Sashiko is right on all four points. On targets
with a fixed board data address the calibration data starts at cal_offset,
so this limit lets a cell above 128 KiB run past the mapping. The limit for
calibration files has the same bug today, and v2 fixes that first.

v2 also reads the cell once in probe, where a provider that is not ready
can defer it. A firmware restart then uses the same buffer, and an empty
cell falls back to the file.

Julius

