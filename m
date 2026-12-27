Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D10606A31F
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 21:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S7mRD5Lh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4zHEXy0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KfbhSOlO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=; b=S7mRD5LhORKPNhVJbfyETqgDLr
	ncqMCYHnxUdypiG3RTyrj00yVVoIXD6YXMhWaVZ5GB02RyJ/k2G/gSRiIiOEsiGe8QPH/tY8/FtM4
	+HMbr9cRvE+wg2ZAjP9PfOl0aED6WteWmruIKVHgseKfEEbsLpaEHWKaOz/BEt/w+XX44ZlfVX85v
	WER/pyySL6dbMuO0dv999KWpb5Qvl0KhJYsTVwI4hr2gnOAw6IILV1UdZgH4paPZXM59bBKD2YsOP
	5EXg/LwfGCaqYPFvG7lB1wZUmxM9GCubiQKNpZPzQvr1imopiOKQgP/0wnhXRXtSQ6Yx3yKKypPXx
	/zRIunNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvkN-00000001JQb-18Ui;
	Sun, 27 Dec 2026 21:25:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvkJ-00000001JQF-3biz
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 21:25:41 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK17n63247054
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 21:25:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=; b=K4
	zHEXy0YrZ+RQ+yLzfi5r3e05p/Y2fwcorhj7GiHLDE/TCR/X1Mp7Z2dvur1JUTrs
	YCIR37/IuEYN6LK+xkrhPlQkWR5BXL9Rwe/mxgvmM2SdxfDFCmDtTy7yeAXlCsVN
	bBZKZXOhO6MhWy9C7vvOMnkDz6Y1kyLS5CobFg+tiDNS7l5ieQidmtnAOB1Nruei
	FWCu+lyjewFst13+fulejRrdAJhrEMP0L6OLk163CSbnGli4+PifJYwUN6ZyId6e
	1RLJH0A78K/7B1wmeWnGnKbiANUgCRiXKCxT32FYk9hondENo8gLwcEiG16iskc3
	+a5lM+MK7e+sTRzvoXiw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rju1fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 21:25:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso547422185a.3
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 13:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798406738; x=1799011538; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=;
        b=KfbhSOlOywNf/7iWijixEkqx2A4U9VK6NzBmrWZxbgw14TZG9sR4uAnnHdPD4USQPS
         Nk1LB3nawJ8JefJwliQbohk7yW2F5CrS5AexhK1byGuSo3z6ND8wnpFOX2ngoSmOoR2r
         YcctmPPeGN+GgJ4s9eAgY1XKmItwW/P7Dj1IJDEwfoMJy62oykf/tkQHQmwP+y6/UOkW
         78h2z6ZrK25AowbNq3StaEIyidjcOGBSD/q+glgiNczexCQMeNSl2o+80zdVMB82MGUV
         YIgMgEOKDjqfeITOGXVI7sVgurXHo+t6wjy+rzcLNhfz1e4L33B2zA4+jPgHztSRld/H
         apyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406738; x=1799011538;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iR1qfv5DZWV3cGGykNN+7Wm/VZzZVvUwayAhPoEZWEo=;
        b=F2Nc11x/FWfGEnPSpY+0R0ylUSDeGfU7SgNuSBXEKRdxNMO0CNIkuG2wRniryclc60
         LPRHt52IwKTDFj1mPdUJcDb+FvtLhTUHGSg944csXoP5HX1Kcmz6+al/bwyv1QJHlKeI
         IU92+RRmw9tHqH8KRxAHkFGHpkqUvC5d0t35evZzPrxup58PAG2Gl/6qEpvFexyO/bBz
         KEUJH30S7BBsQOEZNHTawaBgRChpcKklwrfVEgI50K65LKPSI7KVsfdXK2zCfZpIxyaV
         11xOD0bK0Nsf6yaJ5NiluxK6VFbf3I6HSKnIhkPZGbi55r8+jheO32LR6NL6jUjMoGz/
         e90g==
X-Gm-Message-State: AB4q+uHf9tYCq3La1qFYk2wEZepTV0LOOoTeZklsXngA+DE+YDSRUq/F
	NNi0YfkiMzqEDakRK2Z2O3/Ld6iScq36JCh+lf91kVHeLiS66BSC5nfNfvNMAFCMZaGWpql/MzS
	yWoi9D61E574MzhoVEt6W6xtwg6pY7AhfbJRv0xv/WBQEkpjZHlDPvcTMZUnDb+Kupf4Rm1fWRj
	E=
X-Gm-Gg: AZFdTZer6QFa4djRzkye9TlG+7kvKww3yzATJJ1pJmplgSvTm+wDVG3uHnpo1lCSz3I
	xWWGFsQY5BgbOlInSvLgx9YGr18mvkUfhPE7chPiBpJJbyEIh0RdjFtWGiWIGD9Xltxk5QwdsvC
	/DKD5fa5NQpg8PDht57KFqbpTsZCwJPSz/qkbADoY0qVQVMV53yykR/gR4Iu5+kvGYIyHd0zgkn
	1K49p6bf+6B+G4lRv8A9VYzTeG0LbyeodYKHTpJQam0IEEStYn6cx4WtGFPRcMoU1raIyVu59BD
	8C3X7oio1bzDHKdS0WhDY6pL7ZVv4yKW9U84fs8oHB+GMe5yjJIiA5RrstsBmDJlQIoehFlTmCq
	NUqSkLoTsDySU2OaiX3m3qylfOIPMxmn3Ji0QgYu2kqVfd2EBqbTAErX7YxYLhj0H2J9+bNFK/g
	g4e6nKTu/2vZze2ZmEddODxep1ULj3AnBawzIBpHfBJtlQSbeHgecn3fUxBe+GKGQq7JNLpKpF
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3142802085a.4.1798406738215;
        Sun, 27 Dec 2026 13:25:38 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3142799585a.4.1798406737702;
        Sun, 27 Dec 2026 13:25:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d414f262sm1986521e87.62.2026.12.27.13.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:25:35 -0800 (PST)
Date: Sun, 27 Dec 2026 23:25:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: ath11k@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Subject: ath11k-firmware: WCN6855: hw2.1: Add BDF for SM8450-HDK
Message-ID: <uhinnszru3e3xaylxrq6i6gcj5gdo2hlzi27yty62iiu5xoz4l@67k66ioprzlz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NSBTYWx0ZWRfX6UnK1XYie2nh
 yrcNVUYjnIRw7pmfdndbTiz0JUx2nYoeC5jbwVlkKqQuF1cmbyGb87Hon1kpPdrrALTgAjh/WKJ
 WkLA+0t1Y1sQhDRFh7wYmskUCMuBKak=
X-Proofpoint-ORIG-GUID: UIoels1scwbQ9ktyNcZe3t-ut4NS0b5F
X-Proofpoint-GUID: UIoels1scwbQ9ktyNcZe3t-ut4NS0b5F
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b318253 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=dx8UMRIerZ8-ayNZ_xwA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NSBTYWx0ZWRfX/nAiP3cjAgKr
 RC90xjKUHEZyvmfkdXx80PyHsLe58hs3fwUG92qghV8cpGh+9TpSnd2P0OZJyFDN4isv71fjKD7
 Zg/LADctaE1fhA5M5se1BDGrmVe53GSYTFRAadbUna1jmL3SUacOIeyD5DtnYk4Olsyrpo4trCE
 P6L0D2WY+ycCJ4UP2YLozus9P9dmhC1xUnsXH0qYXmErhQWt03UslSixjgYyMeUvApL2QZZ0wGk
 5ZN6QH9vaxw66eORSCm+mdZfXhvqv6bKKpC9oL93tDyxVIvx1K6YP6F0UYjyrN/7x63OuD8CzRA
 jKDRd0ymdq2VTGOsFc7Mx5EUuGNZJlKnwXAI5B4trZAGfQMd/QYczfTFDwJaW+dFLQDGutA+vNv
 xujFrtwbfRWSrnTI1sg6TBKa/OERUNpiuX1dUfVa1wH2Lk4sJZ1vxLpUpYRnzPJijBl8zCgVBVB
 /j6hvRMNEWn5QFyYnTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_132539_976871_3D4FAED0 
X-CRM114-Status: GOOD (  11.34  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is the board file to be used with the Qualcomm / Lantronix SM8450
Hardware Development Kit. The DT enabling WiFi on this board was merged
in 6.13 and it didn't specify the calibration variant. In order to
reduce a risk of possible clash, I've sent a patch adding board-specific
calibration variant. Note this BDF works only with the nfa765 firmware
(WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1). Trying to load
it with the standard firmware crashes it
(WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41).
The patch to use nfa765 firmware for SM8450 HDK has been submitted
separately.

* description for what hardware this is

 - development kit for Qualcomm SM8450 platforms.

* origin of the board file

 - extracted from the firmware partition on the device

* ids to be used with the board file

  - WCN6855 hw 2.1
    * bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=2,qmi-board-id=167,variant=QC_SM8450_HDK
    * bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=2,qmi-board-id=167
      md5sum ca53e0ee13ac9c46987a0ce970735646
      sha256sum 0b1dcf97c65c23d983bf3c126f69f634550e5d8371c546cc1219722c9f8359f5

-- 
With best wishes
Dmitry

