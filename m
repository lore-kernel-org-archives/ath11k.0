Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D687606A31A
	for <ath11k@archiver.kernel.org>; Thu, 24 Dec 2026 19:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dKrXIQgG;
	dkim=pass (1024-bit key, unprotected) header.d=asandu.eu header.i=@asandu.eu header.a=rsa-sha256 header.s=google header.b=gAU2jo67
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cVOGYNXO+RuWzqi4VXmw4nmyPl7qM5Ol1oeDXQZoUXQ=; b=dKrXIQgGdf2uNgPm4biTu5Kyf2
	Rv1kRu/CujSiaRhDO2BCc4/BBnQhjeTGCNWkI0x3++K4f5m/eXsBh1jg8OZlJzJbX8m0F+xaXYA1V
	HziFAyxHDIInpEPFRfXnqDuBvNEzAPqWUsj1obCBNNU6fVxYtu1v+9wswQ0oTimH98iG4FU6e7/qf
	iCIBlsPkAVUS/gx1oejcIaA1dmgykSz2g1tygdBlCzl1icpmYid+m4B+rSs2qgEHTXzGTUbfvridL
	bK67g7BUdqAlAcIpX5AjtQcU6sT6oxgziCzAVt4W8AROr7Uoje5/Bi0LLCEnf9JD6iABp847Uyl4h
	I55vfYSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgome-0000000FfIW-23iN;
	Thu, 24 Dec 2026 19:47:28 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgomb-0000000FfID-2Ks6
	for ath11k@lists.infradead.org;
	Thu, 24 Dec 2026 19:47:26 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c5d8986e6eso269549e87.1
        for <ath11k@lists.infradead.org>; Thu, 24 Dec 2026 11:47:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798141643; cv=none;
        d=google.com; s=arc-20260327;
        b=ofgfN71U2ZI0Hz6qMtyX2uikbsUeNUGcz/ps8UX631qRmAoTIE9ic3irZLjP2aiVmB
         XK5CwGHx13lWrxURu6WDKpqimgvebTccNt8K+oB1q0hpVa6B97+kdK13dwfrn0PZecX8
         dTBefLrYuEu+jh0iyy+rQsbfMj6GILCGz21fByHp0oaZScJeZ+4RZdP4iabtmL5YKSXD
         fEZSf2ZACfLR9fVXnevRbBaF7evRs185hddKY1USVBNiiqod6ZPyUWXoMbXe3AvKT/XV
         HEC4idDDOHxlZd7xKD48jmeM0MsiNRvPmcgIPrcQnjKFCyTA/cKyNe4daPsTDK8pWSY2
         7s1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=cVOGYNXO+RuWzqi4VXmw4nmyPl7qM5Ol1oeDXQZoUXQ=;
        fh=e7cO/Kps5b+5KtoB5bGHz1sK14rkUgN8Tf9YoDCrNJg=;
        b=n1iTwiYO/60qC69C0vPfjfxP7ygw1l9Wb7stof0uOjYWhPDVPiffQw4Fka3OZbGTDe
         ITZqcCPM756NceklW5LXHWC+tDed7Gq8+m5jxPFmOpYz6WKDI6152ofx+G99t4pJ9GsJ
         3zRRRfSuHY3T5y7O2STdjF7PBwCCVjMcEy4Feq3zGLA7PFvYdV/Pa0C8If0NeEedcPjn
         ciuOFt/o5561jSzmxSjJUjvzt1WGTO/yz/cXF3HtM7ZiKbq/p7N0QQxKttZuBaicXbbS
         WbpwEnBxi55DW8Jt21D8P87yW8JJckLZfjSp++MDxqjPgAN5oK4JK4VDKlhutxpnDYlN
         12uA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asandu.eu; s=google; t=1798141643; x=1798746443; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cVOGYNXO+RuWzqi4VXmw4nmyPl7qM5Ol1oeDXQZoUXQ=;
        b=gAU2jo67CryMhFD5XwpQk38o4oa0NUwVK6km2aZ8p4uHBWnw+7jXPFnCyqmKI6Zrb9
         MXtZ/CwtnIMNcQfhuCLEzJiRTL6HE5tBW8FdGtdWNQ5KcgiAhsv5RU6AjleeGH5a1V/y
         IKBLz0UFpMoJmFRicoHKdLMScqTBNm8vK+k18=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798141643; x=1798746443;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVOGYNXO+RuWzqi4VXmw4nmyPl7qM5Ol1oeDXQZoUXQ=;
        b=OM2U1ROyaTr2HMm0UnjY9+phyX7xKz8TBWjLaCA4UvOqB38uuYSbgn/XSJSLTvf7sk
         E+IXOQ8OS7PRxQhEL8zjGJpPoK7mGPp+WFlVS5mOln5Tx94/0ppcAlm42h0ztB3n1bPG
         B0D27ZGu2TQrYVRGfI+1HqlHmQJn3d7c+tC0FUEMbOc9Fwn7D3Hdxh94KswUiB4/JawM
         1ZDFDXzFVN2dK+i+xZO96DukL6PhEOCSmnLEguLfB/iga4dSxvxGXveyCg7mihm6qkyO
         VFQT8PKgZ/VwUi9PT4YKreUQqkWh0ac3gnz4xqZo62NlA2zW3ac2SDVIuShJLUmfyokz
         lHSA==
X-Gm-Message-State: AB4q+uGxbeOThOtQv/v9HWwI0XWa7ER5JLSS917yHI7HHNMkLs+9ttxQ
	3ekcj5JwVLCO4dknA4VvezGanUvVV0Jwca4IozT+Q48iHB3a4j4pVem4Q9IQCZunVC4gAek5s5j
	uONK9F//Lrz5x7DGkns+qj3G+Y++/fnUWbvj51nuEER3nDyVo6fzYSi/4MA==
X-Gm-Gg: AZFdTZf1SQRkQUmJiTEWQlvPK0EL6QU3C77wZ7p1KrmBrXlxCnp3rCssGGa4DNhIrUE
	f3xwXCOebWLHX/1XitBR0mzd9Aj8g3ITtJ+AK1zslIch86otVK5HgYNNiLGG0yzYyU0uDgThMmr
	IkQAnNt1LRpp/W6JS7G+BX5eJgNihJJYgN2c0/kGukZi90sUiH++jUGaa905D0VHunq+9uK1Wvf
	bim5ocYV01O5+1ulZynMDiqjr2V3aNtWb0UNDDWTvdySHRRM/0kdJVmGZatnnj0MOphBhCFZVl+
	5YciFarEGOdLfmngeJzOZvnhZC04caKMp+czDZQCLfS2qooEn7fBjfsNop6CjMorcVKF3QgLV0P
	GLNFEVsUim8dhCbdMu3T70TBrNCVfOCjcytlgZZuGgSL/mrZAOvg4bIozvScPDL0XVy3a/gg6Vh
	kxAkazlj7v1isnJz6hcmNZJqjWJrP0XInWW+IWS73ZwGWvRFrdj8khGChkoQWuitCpknhrAN+5H
	1s=
X-Received: by 2002:a05:6512:304d:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c5a3cfd8edmr2225545e87.18.1798141643188; Thu, 24 Dec 2026
 11:47:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Adrian Sandu <adrian.sandu@asandu.eu>
Date: Thu, 24 Dec 2026 21:47:19 +0200
X-Gm-Features: Aa3M54qtVLMSBtVJvyocic4AJ2cfPde1txiQ0mj3QM5Ae8A9klQ2IT5DQcivnSA
Message-ID: <CAEG-z2826QH1+ijp--p509t7ovZCiRiQe-DGypx9qhvZOn7AQw@mail.gmail.com>
Subject: ath11k: QCA2066 hw2.1 WLAN.HSP.1.1-03926.13: no 6 GHz rules for
 country RO (Romania)
To: ath11k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_114725_623637_A500965B 
X-CRM114-Status: UNSURE (   2.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I imagine Valve has to request this but maybe somebody has a contact
which can make this happen.
Same issue happened to Samsung initially but they fixed it a long time ago.

https://github.com/ValveSoftware/SteamOS/issues/3242

