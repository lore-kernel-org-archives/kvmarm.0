Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610633;
	b=Ph6Idl4DWtUIHu8an63jdnvPtl84/Z8DE0QIrtH637YFMrJfiD2EGnbcc/6janBPYNVw
	 V103wBHalrY/HHrHQii9r3nu1XKsUvGK9QJAUR53jzgBu1BFFcJk6KaC7MIk1lcIAv7HN
	 UmgOrGM5SjGqQFSs0lSfQdA8kQ1idgL4qN3hAlx64bwNjtUmsmQlq0bbUPEQo2hqH37BA
	 NDAmBx1cj9G6SoOTYlAEw17axwjJxNBMKDT5QXuo8eYg1CYtcxw39UkI5wXkFEWgq7ASY
	 WjW4ec7xQSmysViXxYvGJyB7SStHWqyTzrQqhOt9QufmV6D6lzzXBexTvF6VuoEg+WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610633;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
	b=jBLtY/aL9fI4GGWE2m9vj3D57qiUOHgXhrYl9XPTwqWBTzwK5HQBulPJ9u0Ew/NdirD2
	 p3vofkya15TqPzGZC8QbZgiSKVSd7X8WtipR68IatIFp8fbhkKnPN6mbWZ0BxG4JkNxcE
	 muyNPFFMF1Ff1BBqgbC6x4ghHGeuRMuNgLAJt9hcHPzSbF/pXwCniTdQj2RtsMBVFPlZB
	 XAdbB9BbsJlhGhVElHTQ5nNuYGk1OW2nYj0jeDZpnGKn4++F2PTGY+3kixWyDLhnW5+EL
	 wNO/pAZ1nEFzKkoOD+AfEXX1i3WGD/EgY/83ONtmRx07iwA8KRuHoOqhiEo2g+dud2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0D5QUWn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99082606A333
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 16:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99082606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0D5QUWn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797610631;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
	b=V0D5QUWnmX36HWGUnfYXewuDheXOLmp6a1XsOmYpirP+r4SvJvMjLGCzNUb2VpcWc7cV8e
	b+VyUt8ATs/kZYF2wscxETk3Wiacxsy0wQrcuA3AYl6+3ympILqnr6PR4unqutkJfsO68u
	H4EVvRpzRvhPUX2C6BbtEPTZjCKej9Y=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-OHyTZFepPymhXVtkQNOATg-1; Fri, 18 Dec 2026 16:17:09 +0000
X-MC-Unique: OHyTZFepPymhXVtkQNOATg-1
X-Mimecast-MFC-AGG-ID: OHyTZFepPymhXVtkQNOATg_1797610628
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53522770cso17428475ad.0
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:17:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610628; x=1798215428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YxRdHjNhSi8jrmm2vWCjO8ugvcrJgOnwAEr5224bdmQ=;
        b=Z84JBiBnu/KkhTfFqNZm7DpAA8z8WhiIv99wQT4YYrnSlsbGTmeEyaWwg+Vat69AhC
         xMFmmqxqvSdvk6c6dRZ0+uhDeU5SsoJoiNazK39X7JwoOFED6pXFX5m0diMdmad+Z+pI
         1LkKK6+SpcvZWq7pNGC58JozklFqpTIXX+xHIYv32H0HY7eqKSaN0gnV3K7+wVdQJbrd
         HhM1Gu+ocKwW12yYVSfv+PeehlMpjWrZnDr2wr1XTPQqBVqj/DMU9WMTAtYa5Ky/jBNf
         skVEpi2Ln68iWtgnkfOmuvhu8BFEF4v6pdJ2OmNgvgvztkBxv2MRlG/AaelDtwWsCxcj
         ucnw==
X-Forwarded-Encrypted: i=1; AL+hErGUlahizEvj4P3E4fQs2z2MbVGVuhkTytpOf1eRkRiw2x4zr1Hnv+C/rywgrC0xDPQcjnPce84=@lists.linux.dev
X-Gm-Message-State: AB4q+uEU+lcV9CJDxUMkEvwO6XRfITto3IdvJwxnKnzQQlL0KZ+iW7hL
	8yLAGY8RMeYWTSSvk0R4AVszSKgEjaDt0TwnZw06UKrLFWhIwzrtgsMKwH06gwARo2ZYMaa4kUb
	YtmBqLHsnCRh3MUKGvC2mJQ052bf0eoCUsM5lWSjKZJia3NUKMgquJLDZji47T5oxy1xbtirJOk
	ztwmhB6GTePeAzCYazLuIarVOa/Gd1+GQ/
X-Gm-Gg: AZFdTZdZddamQlUuAaUBPaUe2ObF8souXH55NhpFPLWekG7fm2E5fcZKWo4kRJev7bH
	orUa2Jmz1oHmGwP/vbE3GUivkWsLBvIqUgEXahIKb2UMxTjTDUjh5bM6aE91G0ES55nNEsNVhEx
	2j0NZSFpY07ySgND731gqf3GNr2I3slJIZnbbe5bL4GgqD4kZumht02nvzQaLDvbYyxKusbgqUD
	nktNOXWqthBTyuKiKJvPAqR9s7zXfYU5K82IQdsO7xR/GF8bTO2kAdX7ezXdnB6rOndb4uGNkXA
	tv1AguKvJJUoPtQtWQkN9rCHW8pzHPI=
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr59054435ad.8.1797610627895;
        Fri, 18 Dec 2026 08:17:07 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id
 d9443c01a7336-2f5488e278amr59053875ad.8.1797610627453; Fri, 18 Dec 2026
 08:17:07 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261014162126.964330-1-maz@kernel.org> <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org> <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org> <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org> <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
In-Reply-To: <ayMRkl6no-xIeC3V@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:16:55 +0100
X-Gm-Features: Aa3M54qFUM6KjC_c0zEXp-zFBy9gVzHh9xgrYv_WdJ_xsQvKbMPpG1tj4yZyU-I
Message-ID: <CABgObfY5t6i_a2Vxmx0dpEMWcvGbxN86tFVnoQutHfiMrOjr7g@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
To: Sean Christopherson <seanjc@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Dmytro Maluka <dmaluka@chromium.org>, 
	Amit Machhiwal <amachhiw@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Colton Lewis <coltonlewis@google.com>, Eric Auger <eauger@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Gautam Menghani <gautam@linux.ibm.com>, 
	Gavin Shan <gshan@redhat.com>, Gokul K <gokul02k@gmail.com>, 
	Hemanth Selam <hemanth.selam@gmail.com>, Hiroyuki Katsura <hk590@cam.ac.uk>, 
	Itaru Kitayama <itaru.kitayama@fujitsu.com>, Jack Thomson <jackabt@amazon.com>, 
	Jiaqi Yan <jiaqiyan@google.com>, Joey Gouly <joey.gouly@arm.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
	Jonathan Davies <jonathan.davies@nutanix.com>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Leonardo Bras <leo.bras@arm.com>, Like Xu <likexu@tencent.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Nina Schoetterl-Glausch <nsg@linux.ibm.com>, Oliver Upton <oupton@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sascha Bischoff <sascha.bischoff@arm.com>, 
	Sebastian Ene <sebastianene@google.com>, Sebastian Ott <sebott@redhat.com>, 
	Shen Yongchao <grayhat@foxmail.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Stefan Teodorescu <fane@google.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Steven Price <steven.price@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
	Vincent Donnefort <vdonnefort@google.com>, Wang Han <wanghan@linux.alibaba.com>, 
	Wei-Lin Chang <weilin.chang@arm.com>, Will Deacon <will@kernel.org>, 
	Yuan Yao <yaoyuan@linux.alibaba.com>, Zenghui Yu <zenghui.yu@linux.dev>, 
	Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	Chuanxiao Dong <chuanxiao.dong@intel.com>, Grzegorz Jaszczyk <jaszczyk@chromium.org>, 
	Vineeth Pillai <vineeth@bitbyteword.org>, Aashish Sharma <aashish@aashishsharma.net>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: J0kSqobkeZm4z6GOLJNSJST5ZBrBa33TkKivh5AEj2k_1797610628
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:33=E2=80=AFPM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Marc Zyngier wrote:
> > Sorry, but I can't bring myself to care about lesser architectures ;-)
>
> LOL, love you too Marc :-)

Pulled, love you both and also the s390 folks, even if the result is a
69-patch PR.

Paolo
