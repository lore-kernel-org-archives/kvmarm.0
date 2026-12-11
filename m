Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979595;
	b=jNT3I6UZbNlpq6nvrTOOvvZ7BcCHNLmtMkYd5B2L1DrSjtLZmIrVHzIl3/XLun1NxJ6+
	 QX8nlnDqKoAz6IhxaydHix+fV7TzQl6M8YA/iBzavJFaptMJHEwVdW3MYRd9wGV58htUY
	 P3hcxS1ElDtfgDi2FZ4tFCXyKucZNv9XvZMtPdh9Epba6wMVX1SKXWqTrotSBJW8wSby+
	 z0vWIyrLs3/j8Hy4pXKHyMEB/GmYCl1W/xVppep4GSak3qGGAteLlGj0on+F5uetbKJS8
	 jf/grficI1FF2RfSB95EJRyID1HT2wcW6MRZXmEjlZj3QQ9f67zIPpkqffW+FWhCgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SAfVvVXbS5SfrGVjdAzGykqqHhHhhxaUv1Ze8I4fb2k=;
	b=E6YGSA70TOnPbXCASgetlw0Jwz5VGBznOaD7MOVdpEMebwTfkL+Bjx0ODdv7+AdBdMNc
	 N4B4PJU9nIGoGJVgRev2cup928ruX0edPkH81llc1JoSnTnlh/w8jQkxhd6dcc86/5slA
	 vJHVxaTeK4CsIij5JuaY5w1GEUDpMNxGzFYZtJpxUEtu9SgWvYJWVKG26+4lN2Eh1K8Rc
	 YtiKIv0uSZnN5cNkmWnHrWvLH6/tGwsyE7bG2rWElE+Daqazj+bJVnbYXyi/ZrZhM41YI
	 fnPYy68mWehHIZpGWEkewMH0d4DdW5UUYDWmmEruu7jpRz0IyMsogmZAflGinsGnfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PNOaAkMF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99A7606A31D
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 08:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PNOaAkMF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b33e2ffso20975e9.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 00:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796979593; x=1797584393; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SAfVvVXbS5SfrGVjdAzGykqqHhHhhxaUv1Ze8I4fb2k=;
        b=PNOaAkMFPwvKGnsplxxCTSUswqaIKw9OppWA1neoIpy+//MDjc0P8N7k7AvM+dLPg9
         L4qNw7O+4Yojm9MazbZNkpImVbWzPDzWAvfVJd7RfLMGJ77HRM1PlDQK+oE+xu/Ooi4i
         Jh1BlZMT8jK1Adh3AyxmYqKGkU5j1PsWcMTVkb+s5gQBa8oA+3+oMOLgbom5Xzm8YlYK
         8nfLbyFEoqk13C9V+QBTIKbk3KGKYdmpOzhLWXoie9jEFec2OtvVUesWiZ0Td41jJUqh
         25VNMZGZwq2RxKemkSg3mJD+W8J6uwdiFmClO8X1FEchETwIwBb3xFhyPzL2BmH4HdDR
         /0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979593; x=1797584393;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SAfVvVXbS5SfrGVjdAzGykqqHhHhhxaUv1Ze8I4fb2k=;
        b=Vj2iSQCrEUEk3lPOWAD8qqcSMT2OhBNHv5+iB3gg1Qnvm29olUZN/ErZWK5z9c5LvQ
         oasqbijSF049zQBHvwurOwmGZKVBSFeR4kSTv3DDAF8z+SS3//ZquDHchjfu98Pob9AW
         rARmxTggP0/24+OXoElRsSeBOVzBiT+8htZikjrKc/6afNflI87wIR+ZgTooHzRiE9uT
         DX11RSN97DErkOHx3O+abgx9sbL4RPQDWS7B7ttNtNYDLrA4d3tb7800slBahxT3yOc4
         1RwTcsu4jcXlbsp8m5klnkj/W4hJHR+2Tf/Mip+JFINzf9Swhogn+sN/l7xfw4pmI7Uj
         dVmQ==
X-Forwarded-Encrypted: i=1; AL+hErG3RhpbRCzLGLNpFUTBkrGJrj1TR6fCr/5CvroOFdtqQcwTlX3oEG4zSe5DAKVZq4PtA8HGWtk=@lists.linux.dev
X-Gm-Message-State: APuU4Z86EIgIWo5HQvk+Ef6Vx1dPf9K4OYIIsbyPMv72WMjldm3qreYu
	2EuTwAZbfvik3Xpi3iJTkrS1hNzA5gVayq+hGsAqRs6VCkwfykhD9uocBJKxtrAihA==
X-Gm-Gg: AZFdTZecaNB0kWgITt3FTCBGclUT5yAi6CSYtvrwdHdzcibQBl+Uara5IRq0yhoKceF
	izJohJT+ASPYkHik5MeIGPnzKCFy1OnaL2Rf3iXzu1q7an/j3ySlqZ0zitAWZ+w1QE0+2QIIttn
	DZTd3R/QqtOXJ6kvmZEz3K9m+7idhhzP6HjYU1CdspZFjzqtlPtzOhitdoI0CjEBoQEZs/kZWwa
	SjihniNhdEtuGzb9nNRJUthD6Cy0lsEtXe2MnwYHYPoPLLXGzKVjKwf0820Xk6slhpq7ef3URe+
	JJ1Iu1TtIPlFDVFio79X6Ms4PZ9tUjgVFdKH0kNnLjUPU+9wQWVd+VlCi1CzFJHs/ldvJLTa0cS
	CC5xlxPeSvy2S6ErnE8B3qR4XxVrDEjx9PUVyL6rPRTNgxac3MbEmz+IRHPcnPOG0BZuDhut3EH
	kNdkDgKnKQO+oQ48cIuXwNcoXh/WMTHC8zVF8I072DP0QX98gGLsRWJCcL/9mKLAuc45cbgfrbw
	HmD+HysOkRH+2nC4szXrN0UbfSgkpTdcY6bqKSEH7zsGDC09JtmmccIGBVEGgrsWfps/tJaY285
	w4sEhaUiyM+BNqqVUKMxcTphTWdAbnt7X54OlCp2vUTY2Y3z6vunlyT4h4NjBN6vGh9zO73cimd
	Guy3djF+w++4eCCxH
X-Received: by 2002:a05:600c:5608:b0:4bb:eb00:e0eb with SMTP id 5b1f17b1804b1-4bc2e1cd3ffmr46715e9.23.1796979592733;
        Fri, 11 Dec 2026 00:59:52 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm4167137f8f.50.2026.12.11.00.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:52 -0800 (PST)
Date: Fri, 11 Dec 2026 08:59:48 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Leonardo Bras <leo.bras@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>
Subject: Re: [PATCH v2 19/28] arm64: Add command line switch to disable
 FEAT_S2FWB
Message-ID: <axu7hKbqzAkimmEd@google.com>
References: <20261023205610.1044532-1-oupton@kernel.org>
 <20261023205610.1044532-20-oupton@kernel.org>
 <8633s6wy8e.wl-maz@kernel.org>
 <axlC4hUOh5ipboLk@google.com>
 <861p7qwndx.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <861p7qwndx.wl-maz@kernel.org>

On Wed, Dec 09, 2026 at 02:15:54PM +0000, Marc Zyngier wrote:
> On Wed, 09 Dec 2026 12:00:34 +0000,
> Mostafa Saleh <smostafa@google.com> wrote:
> > 
> > On Wed, Dec 09, 2026 at 10:21:37AM +0000, Marc Zyngier wrote:
> > > On Fri, 23 Oct 2026 21:56:01 +0100,
> > > Oliver Upton <oupton@kernel.org> wrote:
> > > > 
> > > > Assigning noncoherent devices to KVM guests does not work when guest
> > > > memory is forced writeback. There's absolutely no reason to support
> > > > this configuration, especially when disabling FWB is a valid fallback.
> > > > 
> > > > Add a command line switch to disable FWB in anticipation of KVM
> > > > mandating it for noncoherent DMA. Use a kvm_arm alias that can be
> > > > remapped in the distant future to select passthough S2 attributes
> > > > when FEAT_S2FWB becomes mandatory in the architecture.
> > > 
> > > This seems to be going in the wrong direction.
> > > 
> > > If we have non-coherent devices, then the solution is not to expose
> > > something that says "no FWB", but to have a way to make the S1
> > > mappings be the source for attributes, just like we do for the pKVM
> > > host mappings.
> > > 
> > > And it should be done on a per-VM basis when such a non-coherent
> > > device is assigned to the guest, not as a blanket statement that
> > > affects everything.
> > > 
> > > Yes, this will require some extra plumbing, which feels like the polar
> > > opposite of 0c67288e0c8bc ("KVM: arm64: Allow cacheable stage 2
> > > mapping using VMA flags"). This will also have interesting ripple
> > > effects when it comes to safety, and will probably require some
> > > improvement on the RAS handling side...
> > 
> > I was looking into this recently, I just referred to this patch in
> > another thread [1].
> > At the moment, VFIO/IOMMUFD reject non-coherent devices anyway, I
> > was looking into extending support for those devices and my idea
> > for KVM/arm64 was a per-VM FWB disable (likely called from
> > KVM/VFIO bridge or earlier).
> > 
> > Would that be completely unacceptable?
> 
> It isn't that is unacceptable, it is that the ability to set FWB to 0
> is going away. The architecture is moving to FWB being RES1, so
> anything that relies on setting FWB=0 is ultimately doomed. See
> FEAT_HCRMAC in the latest JSON/XML.
> 
> So instead of adding something in we will have to abandon in 5 years,
> I want to see an infrastructure that recognises the issue and make it
> work without this FWB kludge.
> 
> We have the following constraints:
> 
> - people want to be able to map random pieces of memory (PFNMAP) and
>   for the hypervisor to take the coherency at face value (that's the
>   nvidia horror we've already merged)
> 
> - other (or maybe the same?) people want to have non-coherent DMA, for
>   which we need to follow what S1 imposes for the memory attributes
>   (because KVM cannot realistically enforce everything to be NC at S2)
> 
> The only way to achieve these two goals at the same time while keeping
> FWB=1 is to go into "attribute passthrough" mode by setting the
> KVM_PGTABLE_S2_AS_S1 attributes everywhere, and be done with it (and
> preferably only do that when a non-coherent device is assigned).

I see, thanks a lot for the explanation, I will start looking in to
this approach instead and might send an RFC in a in the new year.

Thanks,
Mostafa

> 
> I don't think this is worse than what we have today with FWB=0, as
> long as only *memory* gets these attributes, and that you reintroduce
> the CMOs. It *will* break NV, which relies on FWB==1 for VNCR, but I
> really don't care about that, and people who combine non-coherent
> devices and NV will be laughed out of the room.
> 
> Thanks,
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.
